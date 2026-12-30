fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run(mut p voidptr) {
	set := fn (mut q voidptr, other voidptr) {
		q = other
	}
	mut x := 5
	set(mut p, &x)
	x = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
