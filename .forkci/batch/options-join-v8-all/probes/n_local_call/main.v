fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn same(v &int) &int {
	return unsafe { v }
}

fn run(mut p voidptr) {
	mut x := 5
	p = same(&x)
	x = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
