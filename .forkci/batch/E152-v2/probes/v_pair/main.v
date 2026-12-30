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
	mut n := 0
	p, n = other, 1
	_ = n
}

fn main() {
	mut p := voidptr(1)
	run(mut p, voidptr(2))
	println(num(p))
}
