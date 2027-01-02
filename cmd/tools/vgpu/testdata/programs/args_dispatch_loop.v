import os

const need_embed = u32(23)
const need_revision = u32(24)

enum Buffer {
	source
	files
	result
	tokens
	functions
	code
	object
}

struct Batch {
mut:
	paths    []string
	offsets  []u32
	bytes    []u8
	revision string
	round    int
}

struct Dispatch {
	sizes   [7]u32
	threads [5]u32
mut:
	state  [8]u32
	object []u8
}

fn C.memcpy(voidptr, voidptr, usize) voidptr
fn C.malloc(usize) voidptr
fn C.free(voidptr)

fn submit(batch Batch, sizes &u32, threads &u32, state &u32) int {
	codes := [u32(24), 23, 16, 23, 0, 0]
	mut s := [8]u32{}
	s[0] = codes[batch.round]
	s[1] = 1
	s[2] = 2
	s[3] = unsafe { sizes[0] + threads[0] }
	s[4] = unsafe { state[4] }
	unsafe { C.memcpy(state, &s[0], 32) }
	return if batch.round > 7 { 0 } else { 1 }
}

fn dispatch_metal(batch Batch, mut job Dispatch) ! {
	context := unsafe { C.malloc(10) }
	defer {
		unsafe { C.free(context) }
	}
	if submit(batch, &job.sizes[0], &job.threads[0], &job.state[0]) == 0 {
		return error('submit')
	}
	if job.state[0] == 0 || job.state[0] == 16 {
		length := if job.state[0] == 16 { int(job.state[7] * 12) } else { int(job.state[2]) }
		job.object = unsafe { batch.bytes.data.vbytes(length).clone() }
	}
}

fn dispatch(batch Batch) !Dispatch {
	n := u32(batch.bytes.len)
	mut sizes := [7]u32{}
	sizes[Buffer.source] = n
	sizes[Buffer.files] = u32(batch.offsets.len * 4)
	capacity := if n / 8 + 256 < 65536 { n / 8 + 256 } else { u32(65536) }
	threads := [u32(batch.paths.len), 32, capacity, 32, capacity]!
	mut job := Dispatch{
		sizes:   sizes
		threads: threads
	}
	job.state[4] = u32(batch.paths.len)
	job.state[5] = capacity
	job.state[6] = sizes[Buffer.object]
	dispatch_metal(batch, mut job)!
	return job
}

fn (mut b Batch) append_bytes(path string, bytes []u8, kind u32) ! {
	if kind > 90000 {
		return error('kind')
	}
	b.paths << path
	b.offsets << u32(b.bytes.len)
	b.bytes << bytes
}

fn compile(mut batch Batch) ![]u8 {
	mut job := dispatch(batch)!
	for job.state[0] in [u32(16), need_embed, need_revision] {
		println(job)
		batch.round++
		if job.state[0] == need_revision {
			hash := os.getenv_opt('NO_SUCH_THING') or { 'abc' }
			batch.revision = if hash.bytes().all(it.is_hex_digit()) { hash } else { '' }
			job = dispatch(batch)!
			continue
		}
		if job.state[0] == need_embed {
			start := job.state[1]
			name := batch.bytes[start..start + job.state[2]].bytestr()
			mut file := 0
			for batch.offsets[file + 1] <= start {
				file++
			}
			if batch.bytes[start - 1] == `a` {
				source := batch.paths[file]
				text := match name {
					'DIR' { os.dir(source) }
					'bc' { 'root' }
					else { source }
				}
				batch.append_bytes(source, text.bytes(), job.state[3])!
				job = dispatch(batch)!
				continue
			}
		}
		batch.append_bytes('x', [u8(9)], 2)!
		job = dispatch(batch)!
	}
	println(job)
	return job.object
}

fn main() {
	mut b := Batch{
		paths:   ['a.v', 'b.v']
		offsets: [u32(0), 5, 9]
		bytes:   'abcdefghi'.bytes()
	}
	println(compile(mut b)!)
	println(b)
}
