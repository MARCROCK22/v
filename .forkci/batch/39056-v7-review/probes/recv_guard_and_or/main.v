struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn find[A](a A, ok bool) ?Holder[A] {
	return if ok { Holder[A]{a} } else { none }
}

fn run[A](a A) {
	if h := find(a, true) {
		f := h.names[int]
		println(f(1))
	}
	h := find(a, true) or { return }
	f := h.names[bool]
	println(f(true))
}

fn main() {
	run(1.5)
	run('s')
}
