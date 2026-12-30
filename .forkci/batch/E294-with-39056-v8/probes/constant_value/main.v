struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

const shapes = Wrapped[u8]{1}

fn main() {
	f := shapes.names[u8]
	println(f(2))
	println(other())
}
