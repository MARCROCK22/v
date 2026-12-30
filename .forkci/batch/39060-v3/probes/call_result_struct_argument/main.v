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

struct Item {
	id int
}

fn make() Boxed[Item] {
	return Boxed[Item]{}
}

fn main() {
	println(make().kind[Item]())
}
