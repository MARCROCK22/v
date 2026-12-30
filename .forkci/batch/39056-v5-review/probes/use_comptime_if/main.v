struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn run[A](a A) {
	h := Holder[A]{a}
	$if A is string {
		f := h.names[A]
		println('text ${f(a)}')
	} $else {
		f := h.names[int]
		println('other ${f(1)}')
	}
}

fn main() {
	run(1.5)
	run('s')
}
