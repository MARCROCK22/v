import calc

const print = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.show()
	x := print(1)
	assert x == 1001
}
