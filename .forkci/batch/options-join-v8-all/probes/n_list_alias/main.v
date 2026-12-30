fn run(mut p voidptr) {
	mut l := [1, 2]
	q := &l
	p = q
	l << 3
	println(l)
	println(unsafe { (&[]int(p)).len })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
