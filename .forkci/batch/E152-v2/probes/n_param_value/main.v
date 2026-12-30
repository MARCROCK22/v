fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr, n int) {
	p = &n
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p, 7)
	println(isnil(p))
}
