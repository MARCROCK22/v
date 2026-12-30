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
	defer {
		f := h.names[A]
		println('end ${f(a)}')
	}
	f := unsafe { h.names[int] }
	println(f(1))
	for i in 0 .. 2 {
		g := h.names[bool]
		println('${i} ${g(true)}')
	}
}

fn main() {
	run(1.5)
	run('s')
}
