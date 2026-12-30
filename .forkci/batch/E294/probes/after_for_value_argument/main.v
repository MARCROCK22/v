import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn use[X](f fn (X) string, x X) string {
	return f(x)
}

fn run[A](a A) {
	for shapes in [Wrapped[A]{a}] {
		println(shapes.value)
	}
	r := use(shapes.names[A], a)
	println(r)
}

fn main() {
	run(u8(1))
	run('s')
}
