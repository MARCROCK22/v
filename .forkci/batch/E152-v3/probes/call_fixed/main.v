fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr) {
	mut l := [1, 2]!
	set(mut p, unsafe { voidptr(l) })
	l[0] = 3
	println(read(p))
	println(l)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
