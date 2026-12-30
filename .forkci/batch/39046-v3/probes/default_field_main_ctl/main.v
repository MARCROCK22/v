import calc

fn own_inc(n int) int {
	return n + 1
}

fn main() {
	println(calc.Box{}.n)
	println(own_inc(1))
}
