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

fn same(p byteptr) byteptr {
	return p
}

fn maybe(p byteptr) ?byteptr {
	return p
}

fn run(mut p byteptr, other byteptr) {
	println(num(p))
	println(num(other))
}

fn main() {
	mut p := byteptr(1)
	run(mut p, byteptr(2))
	println(num(p))
}
