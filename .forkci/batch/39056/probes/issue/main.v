struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](_ A) {
	h := Holder[string]{'q'}
	f := h.names[int]
	println(f(1))
}

fn main() {
	run(1.5)
}
