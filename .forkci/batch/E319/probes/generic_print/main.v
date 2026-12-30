fn twice(n int) int {
	return n * 2
}

fn call[T](print fn (T) T, x T) T {
	return print(x)
}

fn main() {
	x := call(twice, 4)
	assert x == 8
}
