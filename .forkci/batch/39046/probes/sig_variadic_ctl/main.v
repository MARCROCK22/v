import calc

fn own_inc(a ...int) int {
	return a.len
}

fn main() {
	println(calc.get())
	println(own_inc(1, 2, 3))
}
