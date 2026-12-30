import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get())
	println(calc.Box[int]{ v: 7 }.text())
	println(inc(1))
}
