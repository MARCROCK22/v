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

fn set(mut b Box, other voidptr) {
	b.p = other
}

fn main() {
	mut b := Box{}
	set(mut b, voidptr(2))
	println(num(b.p))
}
