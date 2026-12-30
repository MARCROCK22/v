fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	for i in 0 .. 3 {
		mut l := [i, i]!
		p = unsafe { voidptr(l) }
		l[0] += 10
		println(read(p))
	}
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
