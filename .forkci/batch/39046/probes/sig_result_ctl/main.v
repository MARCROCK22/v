import calc

fn own_inc(a int) !int {
	return a + 4
}

fn main() {
	println(calc.get())
	println(own_inc(1) or { 0 })
}
