struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) plain() T {
	return h.value
}

type G = Holder[string]

fn main() {
	g := G(Holder[string]{'q'})
	println(g.names[int](1))
	println(g.plain())
}
