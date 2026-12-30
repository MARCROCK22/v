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

fn set(mut p voidptr) {
	p = voidptr(2)
}

fn main() {
	mut b := Box{
		p: voidptr(1)
	}
	set(mut b.p)
	println(num(b.p))
}
