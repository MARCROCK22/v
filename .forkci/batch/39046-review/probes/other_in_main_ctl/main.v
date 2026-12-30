import calc

const act = add

fn add(n int) int {
	return n + 1000
}

fn main() {
	calc.unused()
	println(act(1))
}
