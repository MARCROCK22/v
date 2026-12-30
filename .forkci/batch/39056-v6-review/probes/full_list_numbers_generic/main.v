struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn run[A](a A) {
	h := Holder[int]{1}
	f := h.names[int, f64]
	println(f(2.5))
	g := h.echo[int, f64]
	println(g(2.5))
	println(a)
}

fn main() {
	run(1.5)
	run('s')
}
