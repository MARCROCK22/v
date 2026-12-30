fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [u8(1), 2]!
	p = unsafe { voidptr(byteptr(l)) }
	l[1] = 3
	println(unsafe { (&u8(p))[1] })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
