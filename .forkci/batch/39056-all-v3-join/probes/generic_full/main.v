struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	h := Holder[string]{'q'}
	f := h.names[string, int]
	println(f(1))
	k := Holder[A]{a}
	g := k.names[A, []A]
	println(g([a]))
}

fn main() {
	run(1.5)
	run('s')
}
