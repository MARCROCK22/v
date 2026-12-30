import calc

const println = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.show()
	assert add(1) == 1001
}
