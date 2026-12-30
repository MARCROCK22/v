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
	println((h.names[int])(1))
	f := (h.names[bool])
	println(f(true))
}

fn main() {
	run(1.5)
	run('s')
}
