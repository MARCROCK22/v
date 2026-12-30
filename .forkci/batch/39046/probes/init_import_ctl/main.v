import calc

fn own_inc(n int) int {
	return n + 1
}

fn own_plus(n int) int {
	return n + 2
}

fn main() {
	println(calc.get())
	println(own_inc(1))
	println(own_plus(1))
}
