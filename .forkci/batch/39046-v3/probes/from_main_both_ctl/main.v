import calc

fn own_inc(n int) int {
	return n + 1
}

fn own_add_thousand(n int) int {
	return n + 5
}

fn main() {
	println(calc.get())
	println(calc.inc(1))
	println(own_inc(1))
	println(own_add_thousand(1))
}
