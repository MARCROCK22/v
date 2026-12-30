struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn (h Holder[T]) two[U, V](_ U, _ V) string {
	return '${T.name},${U.name},${V.name}'
}

fn (h Holder[T]) own[T]() T {
	return h.value
}

fn run[A](a A) {
	h := Holder[string]{'q'}
	f := h.two[int]
	println(f(1))
	println(a)
}

fn main() {
	run(1.5)
	run('s')
}
