fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut l := [1, 2]!
	println(read(unsafe { voidptr(l) }))
	l[0] = 3
	println(read(unsafe { &int(l) }))
	println(l)
}
