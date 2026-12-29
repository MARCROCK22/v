struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn top[A](_ A) string {
	h := Holder[string]{'q'}
	return h.names[string, int](1)
}

fn main() {
	h := Holder[string]{'q'}
	println(h.names[string, int](1))
	println(top(1.5))
}
