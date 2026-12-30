import calc

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.new().n)
	println(own_inc(1))
}
