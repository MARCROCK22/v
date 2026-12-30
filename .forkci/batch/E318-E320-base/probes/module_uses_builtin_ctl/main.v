import calc

const act = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.show()
	x := act(1)
	assert x == 1001
}
