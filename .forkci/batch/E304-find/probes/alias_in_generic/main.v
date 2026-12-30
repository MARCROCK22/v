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

fn run[A](a A) {
	g := G[A]{a}
	println(g.names[int](1))
}

fn main() {
	run('q')
	run(true)
}
