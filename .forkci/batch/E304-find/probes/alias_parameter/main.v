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

fn run(g G[string]) {
	println(g.names[int](1))
}

fn main() {
	run(G[string]{'q'})
}
