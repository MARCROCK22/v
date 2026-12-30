import calc

fn inc[T](a T) string {
	return '<${a}>'
}

fn main() {
	println(calc.get())
	println(inc('a'))
	println(inc(3))
}
