import calc

fn own_inc(s string) string {
	return s + s
}

fn main() {
	println(calc.get())
	println(own_inc('a'))
}
