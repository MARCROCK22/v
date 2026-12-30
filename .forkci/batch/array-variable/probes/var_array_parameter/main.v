fn call(array fn (int) int) int {
	return array(2)
}

fn main() {
	println(call(fn (n int) int {
		return n + 1
	}))
}
