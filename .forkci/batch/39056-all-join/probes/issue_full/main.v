struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run(_ f64) {
	h := Holder[string]{'q'}
	f := h.names[string, int]
	println(f(1))
}

fn main() {
	run(1.5)
}
