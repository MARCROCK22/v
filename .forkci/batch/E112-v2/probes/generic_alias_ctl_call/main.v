struct Holder[T] {
	value T
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Id = int
type G[T] = Holder[T]

fn main() {
	g := G[string]{'q'}
	println(g.pair[int](1))
}
