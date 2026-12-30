fn main() {
	a := 7.5
	b := 0.5
	p := &b
	x := a / *p
	println(x)
}
