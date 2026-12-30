fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr, mut q voidptr) {
	mut x := 5
	mut y := 6
	p, q = &x, &y
	x = 7
	y = 8
	println(read(p))
	println(read(q))
	p, q = voidptr(1), voidptr(2)
}

fn main() {
	mut p := voidptr(3)
	mut q := voidptr(4)
	run(mut p, mut q)
	println(u64(p))
	println(u64(q))
}
