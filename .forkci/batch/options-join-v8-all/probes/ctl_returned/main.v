fn read(p voidptr) int {
	return unsafe { *(&int(p)) }
}

fn get() voidptr {
	mut x := 5
	p := voidptr(&x)
	x = 6
	return p
}

fn main() {
	println(read(get()))
}
