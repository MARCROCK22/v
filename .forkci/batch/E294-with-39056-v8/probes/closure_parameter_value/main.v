struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn main() {
	run := fn (shapes Wrapped[u8]) {
		f := shapes.names[u8]
		println(f(2))
	}
	run(Wrapped[u8]{6})
	println(other())
}
