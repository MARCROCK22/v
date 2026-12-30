struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	shapes := &Wrapped[u8]{1}
	f := shapes.names[u8]
	println(f(2))
	println(other())
}
