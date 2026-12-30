struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	h := Holder[string]{'q'}
	println(h.names[int](1))
	println(h.names[A](a))
	println(h.names(a))
}

fn main() {
	run(1.5)
	run('s')
}
