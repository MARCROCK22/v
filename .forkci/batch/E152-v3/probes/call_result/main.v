fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set_if(mut p voidptr, other voidptr) bool {
	if isnil(other) {
		return false
	}
	p = other
	return true
}

fn run(mut p voidptr) {
	mut x := 5
	if !set_if(mut p, &x) {
		println('no')
	}
	x = 6
	println(read(p))
	p = unsafe { nil }
}

fn main() {
	mut p := voidptr(1)
	run(mut p)
	println(isnil(p))
}
