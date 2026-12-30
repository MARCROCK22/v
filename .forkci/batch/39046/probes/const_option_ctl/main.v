import calc

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.get(1))
	println(calc.get(-1))
	println(own_inc(1))
}
