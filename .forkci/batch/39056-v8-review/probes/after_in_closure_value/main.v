import shapes

struct Wrapped[T] {
	value T
}

fn (w Wrapped[T]) names[U](u U) string {
	return 'method ${w.value} ${u}'
}

fn run[A](a A) {
	for shapes in [Wrapped[A]{a}] {
		println(shapes.value)
	}
	g := fn [a] () {
		f := shapes.names[A]
		r := f(a)
		println(r)
	}
	g()
}

fn main() {
	run(u8(1))
	run('s')
}
