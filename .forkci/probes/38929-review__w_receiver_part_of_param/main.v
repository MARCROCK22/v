struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn top[A](a A) string {
	h := Holder[A]{a}
	return h.names[int, int](1)
}

fn main() {
	println(top('s'))
}
