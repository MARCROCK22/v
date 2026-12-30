import calc

fn inc(a int) !int {
	return a + 4
}

fn main() {
	println(calc.get())
	println(inc(1) or { 0 })
}
