type Act = fn (int) int

fn twice(n int) int {
	return n * 2
}

fn call(panic Act) int {
	return panic(4)
}

fn main() {
	x := call(twice)
	assert x == 8
}
