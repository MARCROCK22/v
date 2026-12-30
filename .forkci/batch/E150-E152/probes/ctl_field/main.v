struct Box {
mut:
	p voidptr
}

fn set(mut b Box, other voidptr) {
	b.p = other
}

fn main() {
	x := 5
	mut b := Box{}
	set(mut b, voidptr(&x))
	println(b.p == voidptr(&x))
}
