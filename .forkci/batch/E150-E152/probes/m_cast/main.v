fn set(mut p voidptr, other voidptr) {
	p = voidptr(other)
}

fn main() {
	x := 5
	y := 6
	mut p := voidptr(&x)
	set(mut p, voidptr(&y))
	println(p == voidptr(&y))
}
