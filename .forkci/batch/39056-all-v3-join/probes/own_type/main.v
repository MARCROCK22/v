struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	h := Holder[A]{a}
	f := h.names[A]
	println(f(a))
	g := h.names[[]A]
	println(g([a]))
	k := h.names[map[string]A]
	println(k({
		'k': a
	}))
}

fn main() {
	run(1.5)
	run('s')
}
