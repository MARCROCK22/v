import calc

const panic = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.unused()
	println(panic(1))
}
