fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

type Handle = voidptr

fn run(mut p Handle) {
	mut x := 5
	p = &x
	x = 6
	println(read(voidptr(p)))
	p = unsafe { nil }
}

fn main() {
	mut p := Handle(voidptr(1))
	run(mut p)
	println(isnil(voidptr(p)))
}
