import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.Box{}.n)
	println(inc(1))
}
