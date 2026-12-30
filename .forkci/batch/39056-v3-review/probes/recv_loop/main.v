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
	hs := [Holder[A]{a}, Holder[A]{a}]
	for h in hs {
		f := h.names[int]
		println(f(1))
	}
	for i, h in hs {
		f := h.names[A]
		println('${i} ${f(a)}')
	}
	f := hs[1].names[bool]
	println(f(true))
}

fn main() {
	run(1.5)
	run('s')
}
