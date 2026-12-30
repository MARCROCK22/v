import calc

fn own_inc(s string) string {
	return s + s
}

fn own_is_big(s string) bool {
	return s.len > 1
}

fn main() {
	println(calc.get())
	println(own_inc('a'))
	println(own_is_big('ab'))
}
