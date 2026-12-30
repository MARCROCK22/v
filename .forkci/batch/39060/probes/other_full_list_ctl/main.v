struct Holder[T] {
	value T
}

fn (h Holder[T]) names[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	h := Holder[string]{}
	println(h.names[string, bool](true))
}
