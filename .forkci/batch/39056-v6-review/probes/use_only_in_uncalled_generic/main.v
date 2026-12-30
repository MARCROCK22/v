struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

pub fn never[A](a A) {
	h := Holder[A]{a}
	f := h.names[int]
	println(f(1))
}

fn main() {
	println('ok')
}
