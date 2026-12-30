import calc

fn inc(n int) int {
	return n + 1
}

fn add(n int) int {
	return n + 2
}

fn main() {
	println(calc.get())
	println(inc(1))
	println(add(1))
}
