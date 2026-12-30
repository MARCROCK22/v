fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut o ?voidptr) {
	if mut p := o {
		mut x := 5
		p = &x
		x = 6
		println(read(p))
		p = voidptr(3)
	}
}

fn main() {
	mut o := ?voidptr(voidptr(1))
	run(mut o)
	println(u64(o or { voidptr(9) }))
}
