import calc

fn inc(n int) int {
	return n + 1
}

fn twice(n int) int {
	return n + 7
}

fn main() {
	println(calc.get())
	println(inc(1))
	println(twice(1))
}
