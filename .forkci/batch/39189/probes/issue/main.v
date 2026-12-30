import calc

fn inc(n int) int {
	return n + 1
}

fn main() {
	t := spawn calc.inc(1)
	println(t.wait())
	println(inc(1))
}
