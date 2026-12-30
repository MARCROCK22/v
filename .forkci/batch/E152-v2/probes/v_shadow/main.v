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

fn run(mut p voidptr, other voidptr) {
	{
		mut q := p
		q = other
		println(num(q))
	}
}

fn main() {
	mut p := voidptr(1)
	run(mut p, voidptr(2))
	println(num(p))
}
