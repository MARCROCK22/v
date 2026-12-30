struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn inner[U, T](u U, t T) string {
	h := Holder[T]{t}
	return h.names[T, U](u)
}

fn outer[T, U](t T, u U) string {
	return inner[U, T](u, t) + ' ' + inner[T, U](t, u)
}

fn main() {
	println(outer(1, 's'))
	println(outer(true, 1.5))
}
