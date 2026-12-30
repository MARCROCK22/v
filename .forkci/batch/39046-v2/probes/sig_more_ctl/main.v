import calc

fn own_inc(a int, b int, c int) int {
	return a + b + c
}

fn main() {
	println(calc.get())
	println(own_inc(1, 2, 3))
}
