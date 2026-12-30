fn run(mut p voidptr) {
	mut q := voidptr(4)
	p = &q
	q = voidptr(5)
	println(u64(unsafe { *(&voidptr(p)) }))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
