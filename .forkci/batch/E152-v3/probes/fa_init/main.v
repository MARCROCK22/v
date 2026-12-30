fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [4]int{init: index + 5}
	p = unsafe { voidptr(l) }
	l[0]++
	println(read(p))
	println(l)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
