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

fn make[A, B](x A, y B) string {
	return Pair{
		a: y
		b: x
	}.names()
}

fn main() {
	println(make(1, 'a'))
	println(make(true, 1.5))
}
