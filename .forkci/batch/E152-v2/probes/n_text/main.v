fn run(mut p voidptr) {
	mut s := 'ab'
	p = &s
	s += 'c'
	println(unsafe { *(&string(p)) })
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
