struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) names() string {
	return '${A.name},${B.name}'
}

struct Holder[T] {
	v T
}

fn (h Holder[T]) pair[U](u U) string {
	p := Pair{
		a: u
		b: h.v
	}
	return p.names()
}

fn main() {
	h := Holder[int]{1}
	println(h.pair('a'))
	println(h.pair(true))
}
