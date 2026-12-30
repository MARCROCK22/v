fn twice(n int) int {
	return n * 2
}

fn main() {
	act := twice
	x := act(4)
	assert x == 8
	show(x)
}
