import calc

fn own_add_thousand(n int) int {
	return n + 5
}

fn main() {
	println(calc.inc(1))
	println(own_add_thousand(1))
}
