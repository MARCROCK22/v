struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) kind[U]() string {
	return '${A.name},${B.name},${U.name}'
}

type Named[T] = Pair[string, T]

fn main() {
	n := Named[int]{}
	println(n.kind[bool]())
}
