fn sum(n int, m int) int {
	return n + m
}

fn call(println fn (int, int) int) int {
	return println(4, 5)
}

fn main() {
	x := call(sum)
	assert x == 9
}
