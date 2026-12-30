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
	h := Holder[A]{a}
	f := h.echo[A]
	println(f(a))
	g := h.echo[int]
	println(g(5))
}

fn main() {
	run(1.5)
	run('s')
}
