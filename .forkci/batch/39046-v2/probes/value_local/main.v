import calc

fn inc(s string) string {
	return s + s
}

fn main() {
	println(calc.get())
	println(inc('a'))
}
