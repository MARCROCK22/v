struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) kind[U]() string {
	return '${A.name},${B.name},${U.name}'
}

type Flip[X, Y] = Pair[Y, X]

fn main() {
	f := Flip[int, string]{}
	println(f.kind[bool]())
}
