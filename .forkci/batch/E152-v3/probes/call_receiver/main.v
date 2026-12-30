fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Item {
mut:
	n int
}

fn (x &Item) give(mut p voidptr) {
	p = x
}

fn run(mut p voidptr) {
	mut x := Item{5}
	x.give(mut p)
	x.n = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
