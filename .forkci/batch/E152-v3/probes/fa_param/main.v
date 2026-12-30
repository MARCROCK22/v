fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr, l [2]int) {
	p = unsafe { voidptr(l) }
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p, [7, 8]!)
	println(isnil(p))
}
