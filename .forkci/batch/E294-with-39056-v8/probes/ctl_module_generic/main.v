import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	println(shapes.names[A](a))
	f := shapes.names[A]
	println(f(a))
	println(shapes.names(a))
}

fn main() {
	run(u8(1))
	run('s')
}
