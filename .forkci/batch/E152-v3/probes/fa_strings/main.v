fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := ['a', 'b']!
	p = unsafe { voidptr(l) }
	l[1] = 'c'
	println(unsafe { (&string(p))[1] })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
