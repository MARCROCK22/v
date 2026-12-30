fn one() int {
	return 1
}

fn call(act fn () int) int {
	return act()
}

fn main() {
	x := call(one)
	assert x == 1
}
