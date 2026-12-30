fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

struct Item {
mut:
	n int
}

fn run(mut p voidptr) {
	mut x := Item{5}
	set(mut p, &x)
	x.n = 6
	println(read(p))
	println(x.n)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
