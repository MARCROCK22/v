import calc

fn own_inc(a f64) f64 {
	return a + 1
}

fn main() {
	println(calc.get())
	println(own_inc(1.5))
}
