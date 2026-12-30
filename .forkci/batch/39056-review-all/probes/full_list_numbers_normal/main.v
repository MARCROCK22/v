struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn main() {
	h := Holder[int]{1}
	f := h.names[int, f64]
	println(f(2.5))
	g := h.echo[int, f64]
	println(g(2.5))
}
