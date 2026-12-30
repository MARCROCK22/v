struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](shapes Wrapped[A], a A) {
	f := shapes.names[A]
	r := f(a)
	println(r)
	println(other())
}

fn main() {
	run(Wrapped[u8]{1}, u8(1))
	run(Wrapped[string]{'s'}, 's')
}
