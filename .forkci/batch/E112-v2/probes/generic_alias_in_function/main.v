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

fn run[A](a A) {
	g := G[A]{a}
	f := g.pair[int]
	println(f(1))
}

fn main() {
	run('q')
}
