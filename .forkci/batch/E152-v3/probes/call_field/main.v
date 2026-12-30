fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

struct Box {
mut:
	p voidptr
}

fn main() {
	mut x := 5
	mut b := Box{}
	set(mut b.p, &x)
	x = 6
	println(read(b.p))
}
