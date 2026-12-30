struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	shapes := &Wrapped[u8]{1}
	println(shapes.names[u8](2))
	println(other())
}
