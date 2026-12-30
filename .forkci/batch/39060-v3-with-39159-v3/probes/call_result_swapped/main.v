struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) kind[U]() string {
	return '${A.name},${B.name},${U.name}'
}

type Flip[X, Y] = Pair[Y, X]

struct Shop {
	flip Flip[u8, bool]
}

fn make() Flip[int, string] {
	return Flip[int, string]{}
}

fn main() {
	println(make().kind[bool]())
	println(Shop{}.flip.kind[int]())
}
