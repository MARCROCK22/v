fn main() {
	a := 20
	b := 2
	p := &b
	x := a / *p + a / *p
	println(x)
}
