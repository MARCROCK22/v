import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	for shapes in [Wrapped[A]{a}] {
		println(shapes.names(a))
	}
	println(shapes.names(a))
}

fn main() {
	run(u8(1))
	run('s')
}
