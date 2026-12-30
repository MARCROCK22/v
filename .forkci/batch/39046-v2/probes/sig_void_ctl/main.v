import calc

fn own_inc(a int) {
	println(a)
}

fn main() {
	println(calc.get())
	own_inc(4)
}
