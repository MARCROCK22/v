fn twice(n int) int {
	return n * 2
}

fn main() {
	panic := twice
	x := panic(4)
	assert x == 8
	show(x)
}
