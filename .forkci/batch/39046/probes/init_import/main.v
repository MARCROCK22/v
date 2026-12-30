import calc

fn inc(n int) int {
	return n + 1
}

fn plus(n int) int {
	return n + 2
}

fn main() {
	println(calc.get())
	println(inc(1))
	println(plus(1))
}
