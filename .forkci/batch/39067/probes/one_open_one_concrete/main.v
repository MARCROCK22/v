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

fn make[T](x T) string {
	return Pair{
		a: x
		b: 'text'
	}.names()
}

fn main() {
	println(make(2))
	println(make('a'))
}
