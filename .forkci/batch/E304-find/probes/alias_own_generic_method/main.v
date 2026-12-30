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

fn (g G[T]) own[U](u U) string {
	return 'own ${g.value} ${u}'
}

fn main() {
	g := G[string]{'q'}
	println(g.own[int](1))
}
