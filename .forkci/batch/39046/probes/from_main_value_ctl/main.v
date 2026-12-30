import calc

fn own_add_thousand(n int) int {
	return n + 5
}

fn apply(f fn (int) int, n int) int {
	return f(n)
}

fn main() {
	f := calc.inc
	println(f(1))
	println(apply(calc.inc, 2))
	println(own_add_thousand(1))
}
