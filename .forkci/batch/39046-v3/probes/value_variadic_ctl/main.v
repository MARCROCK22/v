import calc

fn own_total(s string) string {
	return s + s
}

fn main() {
	println(calc.get())
	println(own_total('a'))
}
