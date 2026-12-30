struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	h := Holder[string]{'q'}
	println(h.names[string, int](1))
	println(h.names[int](1))
}
