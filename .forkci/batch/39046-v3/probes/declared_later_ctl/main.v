import calc

fn own_inc(s string) string {
	return s + s
}

fn own_again(s string) string {
	return s
}

fn main() {
	println(calc.get())
	println(own_inc('a'))
	println(own_again('b'))
}
