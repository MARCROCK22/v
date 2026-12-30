struct Holder[T] {
	value T
}

fn (h Holder[T]) pair(u int) string {
	return '${h.value}|${u}'
}

type G[T] = Holder[T]

fn main() {
	g := G[string]{'q'}
	f := g.pair
	println(f(1))
}
