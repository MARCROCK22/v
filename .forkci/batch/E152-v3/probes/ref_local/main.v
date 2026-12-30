fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Item {
mut:
	n int
}

fn run(mut p voidptr) {
	mut x := &Item{5}
	p = x
	x.n = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
