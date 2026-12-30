struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

struct Wrap[T] {
	Holder[T]
}

fn run[A](w Wrap[A], a A) {
	f := w.names[A, int]
	println(f(1))
	println(a)
}

fn main() {
	run(Wrap[string]{Holder[string]{'q'}}, 's')
}
