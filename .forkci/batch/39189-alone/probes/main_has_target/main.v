import calc

fn add_thousand(n int) int {
	return n + 1
}

fn main() {
	t := spawn calc.inc(1)
	println(t.wait())
	println(add_thousand(1))
}
