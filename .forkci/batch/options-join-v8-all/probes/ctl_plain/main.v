fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn main() {
	mut x := 5
	mut p := voidptr(1)
	p = &x
	x = 6
	println(read(p))
	mut other := 7
	p = &other
	other++
	println(read(p))
	println(x)
}
