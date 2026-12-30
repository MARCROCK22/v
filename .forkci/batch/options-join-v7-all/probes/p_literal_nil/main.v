fn num(v voidptr) string {
	return '${u64(v)}'
}

struct Item {
	x int
	n int
}

struct Box {
mut:
	p voidptr
}

fn main() {
	run := fn (mut p voidptr) {
		p = unsafe { nil }
	}
	mut p := voidptr(1)
	run(mut p)
	println(num(p))
}
