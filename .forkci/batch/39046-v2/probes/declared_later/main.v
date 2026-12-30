import calc

fn inc(s string) string {
	return s + s
}

fn again(s string) string {
	return s
}

fn main() {
	println(calc.get())
	println(inc('a'))
	println(again('b'))
}
