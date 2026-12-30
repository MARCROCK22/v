fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn run(mut p voidptr) {
	mut l := [1, 2]!
	set(mut p, &l[1])
	l[1] = 3
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
