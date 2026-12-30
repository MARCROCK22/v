fn set(mut p charptr, other charptr) {
	p = other
}

fn main() {
	x := 5
	y := 6
	mut p := charptr(&x)
	set(mut p, charptr(&y))
	println(p == charptr(&y))
}
