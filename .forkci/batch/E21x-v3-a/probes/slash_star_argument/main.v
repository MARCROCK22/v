fn twice(n int) int {
	return n * 2
}

fn main() {
	a := 7
	b := 2
	p := &b
	println(twice(a / *p))
	println(a * b)
}
