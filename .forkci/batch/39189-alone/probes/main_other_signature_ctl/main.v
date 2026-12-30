import calc

fn inc(s string, n int) string {
	return '${s}${n}'
}

fn main() {
	t := spawn calc.inc(1)
	println(t.wait())
	println(inc('a', 2))
}
