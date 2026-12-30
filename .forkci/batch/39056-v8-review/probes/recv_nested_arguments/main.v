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
	h := Holder[Holder[A]]{Holder[A]{a}}
	f := h.echo[Holder[A]]
	println(f(Holder[A]{a}).value)
	g := h.value.names[int]
	println(g(1))
	k := Holder[[]A]{[a]}
	m := k.names[A]
	println(m(a))
	w := Holder[map[string]A]{{
		'x': a
	}}
	n := w.names[A]
	println(n(a))
}

fn main() {
	run(1.5)
	run('s')
}
