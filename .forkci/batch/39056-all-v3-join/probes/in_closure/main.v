struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	h := Holder[A]{a}
	f := fn [h, a] [A]() string {
		g := h.names[int]
		k := h.names[A]
		return g(1) + ' ' + k(a)
	}
	println(f())
}

fn main() {
	run(1.5)
	run('s')
}
