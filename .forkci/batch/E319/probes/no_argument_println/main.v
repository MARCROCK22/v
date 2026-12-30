fn one() int {
	return 1
}

fn call(println fn () int) int {
	return println()
}

fn main() {
	x := call(one)
	assert x == 1
}
