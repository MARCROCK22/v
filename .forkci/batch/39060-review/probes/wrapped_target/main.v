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

fn (mut h Holder[T]) put[U](x T, _ U) string {
	h.value = x
	return '${h.value},${U.name}'
}

type Listed[T] = Holder[[]T]

fn make() Listed[int] {
	return Listed[int]{[1, 2]}
}

fn main() {
	b := make()
	println(b.kind[bool]())
	println(make().kind[bool]())
	println([make()][0].names[int](1))
}
