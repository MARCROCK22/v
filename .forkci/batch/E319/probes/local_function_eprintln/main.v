fn twice(n int) int {
	return n * 2
}

fn main() {
	eprintln := twice
	x := eprintln(4)
	assert x == 8
	show(x)
}
