import calc

fn inc(s string) string {
	return s + s
}

fn is_big(s string) bool {
	return s.len > 1
}

fn main() {
	println(calc.get())
	println(inc('a'))
	println(is_big('ab'))
}
