struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn top[T](t T) string {
	h := Holder[T]{t}
	return h.names[int, T](t)
}

fn main() {
	println(top('s'))
}
