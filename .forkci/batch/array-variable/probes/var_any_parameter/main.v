fn call(any fn (int) int) int {
	return any(2)
}

fn main() {
	println(call(fn (n int) int {
		return n + 1
	}))
}
