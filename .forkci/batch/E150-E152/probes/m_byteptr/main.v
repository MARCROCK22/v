fn set(mut p byteptr, other byteptr) {
	p = other
}

fn main() {
	x := 5
	y := 6
	mut p := byteptr(&x)
	set(mut p, byteptr(&y))
	println(p == byteptr(&y))
}
