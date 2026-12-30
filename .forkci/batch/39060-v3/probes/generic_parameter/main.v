struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn show[T](b Boxed[T]) string {
	return b.kind[bool]()
}

fn main() {
	println(show(Boxed[string]{}))
	println(show(Boxed[int]{}))
}
