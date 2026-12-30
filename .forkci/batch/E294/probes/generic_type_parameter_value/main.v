struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](shapes A) {
	f := shapes.names[int]
	println(f(5))
}

fn main() {
	run(Wrapped[u8]{1})
	run(Wrapped[string]{'s'})
	println(other())
}
