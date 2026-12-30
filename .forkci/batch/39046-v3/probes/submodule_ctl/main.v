import calc.deep

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(deep.get())
	println(own_inc(1))
}
