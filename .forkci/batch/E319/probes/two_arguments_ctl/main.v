fn sum(n int, m int) int {
	return n + m
}

fn call(act fn (int, int) int) int {
	return act(4, 5)
}

fn main() {
	x := call(sum)
	assert x == 9
}
