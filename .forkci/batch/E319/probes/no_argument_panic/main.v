fn one() int {
	return 1
}

fn call(panic fn () int) int {
	return panic()
}

fn main() {
	x := call(one)
	assert x == 1
}
