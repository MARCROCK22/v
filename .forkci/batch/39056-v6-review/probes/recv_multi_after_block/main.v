struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn pair[A](a A) (Holder[A], int) {
	return Holder[A]{a}, 2
}

fn run[A](a A) {
	if true {
		h := Holder[bool]{true}
		f := h.names[int]
		println(f(1))
	}
	h, n := pair(a)
	f := h.names[int]
	println('${f(1)} ${n}')
}

fn main() {
	run(1.5)
	run('s')
}
