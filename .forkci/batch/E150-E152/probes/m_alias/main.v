type Handle = voidptr

fn set(mut p Handle, other Handle) {
	p = other
}

fn main() {
	x := 5
	y := 6
	mut p := Handle(&x)
	set(mut p, Handle(&y))
	println(p == Handle(&y))
}
