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

fn inner(mut p byteptr, other byteptr) {
	p = other
}

fn run(mut p byteptr, other byteptr) {
	old, n := p, 1
	p = other
	println(num(old))
	println(n)
}

fn main() {
	mut p := byteptr(1)
	run(mut p, byteptr(2))
	println(num(p))
}
