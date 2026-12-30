fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

struct Holder {
mut:
	l [2]int
}

fn run(mut p voidptr) {
	mut h := Holder{}
	p = unsafe { voidptr(h.l) }
	h.l[0] = 3
	println(read(p))
	println(h.l)
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
