import calc

fn inc(n int) int {
	return n + 1
}

fn add_thousand(n int) int {
	return n + 5
}

fn main() {
	println(calc.get())
	println(calc.inc(1))
	println(inc(1))
	println(add_thousand(1))
}
