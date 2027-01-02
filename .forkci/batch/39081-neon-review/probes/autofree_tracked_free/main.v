@[heap]
struct Log {
mut:
	freed []int
}

struct Resource {
	id    int
	label string
	log   &Log
}

fn (mut r Resource) free() {
	unsafe {
		r.log.freed << r.id
	}
}

type NamedRes = Resource

fn (r NamedRes) str() string {
	return 'NR(${r.id}:${r.label})'
}

fn same[T](x T) T {
	return x
}

fn run_one(log &Log) {
	r := NamedRes{
		id:    1
		label: 'one_'.repeat(4)
		log:   log
	}
	println(same(r))
	println(r.label)
	println(log.freed.len)
}

fn main() {
	log := &Log{}
	run_one(log)
	println(log.freed)
}
