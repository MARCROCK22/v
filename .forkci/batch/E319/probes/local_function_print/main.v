fn twice(n int) int {
	return n * 2
}

fn main() {
	print := twice
	x := print(4)
	assert x == 8
	show(x)
}
