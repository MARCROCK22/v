import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get(1))
	println(calc.get(-1))
	println(calc.pass(1) or { 0 })
	println(inc(1))
}
