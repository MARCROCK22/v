fn sum(n int, m int) int {
	return n + m
}

fn call(panic fn (int, int) int) int {
	return panic(4, 5)
}

fn main() {
	x := call(sum)
	assert x == 9
}
