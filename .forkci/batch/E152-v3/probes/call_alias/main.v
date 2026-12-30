fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr) {
	mut x := 5
	q := &x
	set(mut p, q)
	x = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
