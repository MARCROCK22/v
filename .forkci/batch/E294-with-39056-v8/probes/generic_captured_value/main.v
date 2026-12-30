struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	shapes := Wrapped[A]{a}
	inner := fn [shapes, a] [A]() {
		f := shapes.names[A]
		println(f(a))
	}
	inner[A]()
}

fn main() {
	run(u8(1))
	run('s')
	println(other())
}
