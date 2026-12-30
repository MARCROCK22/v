fn main() {
	set := fn (mut p voidptr, other voidptr) {
		p = other
	}
	x := 5
	y := 6
	mut p := voidptr(&x)
	set(mut p, voidptr(&y))
	println(p == voidptr(&y))
}
