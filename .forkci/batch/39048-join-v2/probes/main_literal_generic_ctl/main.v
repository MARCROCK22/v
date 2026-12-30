import calc

fn mine[T](a T) string {
	return '<${a}>'
}

fn main() {
	println(calc.get())
	println(mine('a'))
}
