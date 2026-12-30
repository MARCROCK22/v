fn main() {
	a := 7
	b := 2
	p := &b
	println(a / (*p))
	println(a * b)
}
