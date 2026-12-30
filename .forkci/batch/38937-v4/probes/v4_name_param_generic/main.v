import m

fn show[T](size T) string {
	return m.Box{}.s() + " ${size}"
}

fn main() {
	println(show('p'))
	println(show(500))
}
