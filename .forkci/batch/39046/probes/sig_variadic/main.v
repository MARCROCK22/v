import calc

fn inc(a ...int) int {
	return a.len
}

fn main() {
	println(calc.get())
	println(inc(1, 2, 3))
}
