fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	run := fn (mut p voidptr) {
		mut x := 5
		p = &x
		x = 6
		println(read(p))
		p = unsafe { nil }
	}
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
