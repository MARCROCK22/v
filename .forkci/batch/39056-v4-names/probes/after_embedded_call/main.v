import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

struct Outer[T] {
	Wrapped[T]
}

fn run[A](a A) {
	for shapes in [Outer[A]{Wrapped[A]{a}}] {
		println(shapes.value)
	}
	r := shapes.names[A](a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
