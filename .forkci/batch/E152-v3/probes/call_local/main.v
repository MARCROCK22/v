fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn set(mut p voidptr, other voidptr) {
	p = other
}

fn main() {
	mut x := 5
	mut q := unsafe { nil }
	set(mut q, &x)
	x = 6
	println(read(q))
	mut y := 7
	set(mut q, &y)
	y++
	println(read(q))
	println(x)
}
