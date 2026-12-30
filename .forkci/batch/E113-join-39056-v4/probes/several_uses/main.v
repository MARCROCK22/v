struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	h := Holder[string]{'q'}
	if true {
		f := h.names[int]
		println(f(1))
	}
	f := h.names[A]
	println(f(a))
	mut g := h.names[A]
	g = h.names[A]
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
}
