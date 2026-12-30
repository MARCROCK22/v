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

fn same(p voidptr) voidptr {
	return p
}

fn maybe(p voidptr) ?voidptr {
	return p
}

fn inner(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr, other voidptr) {
	mut b := Box{}
	b.p = p
	p = other
	println(num(b.p))
}

fn main() {
	mut p := voidptr(1)
	run(mut p, voidptr(2))
	println(num(p))
}
