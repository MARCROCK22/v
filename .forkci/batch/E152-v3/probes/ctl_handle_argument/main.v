fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

type Handle = voidptr

fn set(mut h Handle, other Handle) {
	h = other
}

fn main() {
	mut x := 5
	mut h := Handle(unsafe { nil })
	set(mut h, Handle(voidptr(&x)))
	x = 6
	println(read(voidptr(h)))
}
