struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) names() string {
	return '${A.name},${B.name}'
}

fn (p Pair[A, B]) swap() Pair[B, A] {
	return Pair[B, A]{
		a: p.b
		b: p.a
	}
}

fn make[X, Y](x X, y Y) string {
	return Pair{
		a: x
		b: y
	}.names()
}

fn main() {
	println(make(1, 'a'))
	println(make(true, 1.5))
}
