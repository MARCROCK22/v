struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn (shapes Wrapped[T]) run() {
	println(shapes.names[string]('s'))
}

fn main() {
	w := Wrapped[u8]{4}
	w.run()
	println(other())
}
