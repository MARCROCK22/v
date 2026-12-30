struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run(mut shapes Wrapped[u8]) {
	f := shapes.names[string]
	println(f('s'))
}

fn main() {
	mut w := Wrapped[u8]{4}
	run(mut w)
	println(other())
}
