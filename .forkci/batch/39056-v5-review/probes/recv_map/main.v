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
	hs := {
		'k': Holder[A]{a}
	}
	for k, h in hs {
		f := h.names[int]
		println('${k} ${f(1)}')
	}
	f := hs['k'].names[bool]
	println(f(true))
}

fn main() {
	run(1.5)
	run('s')
}
