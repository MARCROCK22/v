fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	mut l := [1, 2]!
	p = if l.len == 2 { unsafe { voidptr(l) } } else { unsafe { nil } }
	l[0] = 3
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
