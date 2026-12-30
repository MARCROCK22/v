const act = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	x := act(1)
	assert x == 1001
}
