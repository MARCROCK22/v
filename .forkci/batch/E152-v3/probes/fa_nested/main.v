fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [[1, 2]!, [3, 4]!]!
	p = unsafe { voidptr(l[1]) }
	l[1][0] = 5
	println(read(p))
	println(l)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
