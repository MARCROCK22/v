struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) plain() T {
	return h.value
}

type G[T] = Holder[T]

fn main() {
	g := Holder[string]{'q'}
	f := g.names[int]
	println(f(1))
	println(g.names[int](1))
}
