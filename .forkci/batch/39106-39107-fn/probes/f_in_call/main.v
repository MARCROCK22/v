fn one() int {
	return 1
}



fn main() {
	x := one() in [2, one()]
	println(x)
}
