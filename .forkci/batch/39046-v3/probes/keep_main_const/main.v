import calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

fn main() {
	println(inc(1))
	println(calc.inc(1))
}
