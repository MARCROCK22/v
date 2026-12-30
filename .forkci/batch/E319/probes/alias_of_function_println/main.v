type Act = fn (int) int

fn twice(n int) int {
	return n * 2
}

fn call(println Act) int {
	return println(4)
}

fn main() {
	x := call(twice)
	assert x == 8
}
