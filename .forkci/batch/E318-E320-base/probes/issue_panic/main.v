const panic = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	x := panic(1)
	assert x == 1001
}
