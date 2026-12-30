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

fn (h Holder[T]) turn[U](x U) Boxed[U] {
	return Boxed[U]{
		value: x
	}
}

fn main() {
	b := Boxed[string]{}
	println(b.turn[int](1).kind[bool]())
}
