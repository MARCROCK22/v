import calc

fn own_inc(mut a []int) {
	a << 5
}

fn main() {
	println(calc.get())
	mut n := [1]
	own_inc(mut n)
	println(n)
}
