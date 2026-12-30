import calc

fn own_inc[T](a T) string {
	return '<${a}>'
}

fn main() {
	println(calc.get())
	println(own_inc('a'))
	println(own_inc(3))
}
