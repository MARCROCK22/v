fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [1, 2]!
	p = unsafe { &int(l) }
	l[1] = 3
	println(unsafe { (&int(p))[1] })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
