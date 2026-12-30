fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn run[T](mut p voidptr, v T) T {
	mut x := v
	p = &x
	x = x + x
	seen := unsafe { *(&T(p)) }
	p = unsafe { nil }
	return seen
}

fn main() {
	mut p := voidptr(1)
	println(run(mut p, 5))
	println(run(mut p, 1.5))
	println(isnil(p))
}
