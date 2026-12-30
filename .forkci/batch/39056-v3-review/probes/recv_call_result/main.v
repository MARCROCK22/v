struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

fn make_holder[A](a A) Holder[A] {
	return Holder[A]{a}
}

fn run[A](a A) {
	f := make_holder(a).names[int]
	println(f(1))
	g := Holder[A]{a}.names[bool]
	println(g(true))
}

fn main() {
	run(1.5)
	run('s')
}
