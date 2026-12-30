import shapes

fn run[A](a A) {
	for shapes in [Wrapped[A]{a}] {
		println(sizeof(shapes.value))
	}
	f := shapes.names[A]
	println(f(a))
}

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](_ U) string {
	return 'wrapped'
}

fn main() {
	run(u8(1))
}
