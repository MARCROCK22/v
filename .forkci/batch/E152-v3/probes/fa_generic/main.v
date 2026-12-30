fn run[T](mut p voidptr, v T) T {
	mut l := [v, v]!
	p = unsafe { voidptr(l) }
	l[1] = v + v
	r := unsafe { (&T(p))[1] }
	p = unsafe { nil }
	return r
}

fn main() {
	mut p := voidptr(1)
	println(run(mut p, 4))
	println(run(mut p, u8(5)))
	println(isnil(p))
}
