import calc

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	calc.get()
	println(own_inc(1))
}
