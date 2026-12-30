const println = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	x := println(1)
	assert x == 1001
}
