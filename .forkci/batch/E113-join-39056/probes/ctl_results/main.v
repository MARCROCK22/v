struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) (T, U) {
	return h.value, u
}

fn (h Holder[T]) maybe[U](u U, ok bool) ?U {
	return if ok { u } else { none }
}

fn (h Holder[T]) many[U](us ...U) int {
	return us.len
}

fn run(a string) {
	h := Holder[string]{a}
	f := h.pair[int]
	x, y := f(3)
	println(x)
	println(y)
	g := h.maybe[string]
	z := g(a, true) or { a }
	println(z)
	k := h.many[string]
	println(k(a, a, a))
}

fn main() {
	run('s')
}
