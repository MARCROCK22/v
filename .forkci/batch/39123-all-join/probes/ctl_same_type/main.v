struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	h := Holder[int]{1}
	f := h.names[int, int]
	println(f(1))
	g := h.names[int]
	println(g(1))
}
