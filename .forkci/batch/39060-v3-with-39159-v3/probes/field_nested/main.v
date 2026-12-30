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

struct Shelf {
	box Boxed[string]
}

struct Shop {
	shelf Shelf
}

fn main() {
	s := Shop{}
	println(s.shelf.box.names[int](1))
}
