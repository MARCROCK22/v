fn twice(n int) int {
	return n * 2
}

fn main() {
	a := 7
	b := 2
	println(twice(a) - -twice(b))
	println(a * b)
}
