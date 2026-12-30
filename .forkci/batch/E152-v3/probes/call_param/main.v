fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr, n int) {
	set(mut p, &n)
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p, 7)
	println(isnil(p))
}
