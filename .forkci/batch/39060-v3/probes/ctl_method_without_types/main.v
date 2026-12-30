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

fn (h Holder[T]) get() T {
	return h.value
}

fn make_int() Boxed[int] {
	return Boxed[int]{
		value: 5
	}
}

fn main() {
	println(make_int().get())
}
