struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run(shapes Wrapped[u8]) {
	f := shapes.names[string]
	println(f('s'))
}

fn main() {
	run(Wrapped[u8]{4})
	println(other())
}
