struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn pair() (int, Wrapped[u8]) {
	return 1, Wrapped[u8]{9}
}

fn main() {
	n, shapes := pair()
	println(n)
	println(shapes.names[u8](2))
	println(other())
}
