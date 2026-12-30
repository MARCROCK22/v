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

struct Shelf[T] {
	box Boxed[T]
}

fn show[T](s Shelf[T]) string {
	return s.box.kind[bool]()
}

fn main() {
	println(show(Shelf[string]{}))
	println(show(Shelf[int]{}))
}
