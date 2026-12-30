struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](shapes A) {
	println(shapes.names[int](5))
}

fn main() {
	run(Wrapped[u8]{1})
	run(Wrapped[string]{'s'})
	println(other())
}
