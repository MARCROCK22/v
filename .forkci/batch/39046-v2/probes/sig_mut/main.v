import calc

fn inc(mut a []int) {
	a << 5
}

fn main() {
	println(calc.get())
	mut n := [1]
	inc(mut n)
	println(n)
}
