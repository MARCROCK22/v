import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get())
	println(calc.both(inc, 1))
}
