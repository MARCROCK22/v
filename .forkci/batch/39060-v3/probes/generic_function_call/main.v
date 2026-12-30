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

fn wrap[T](x T) Boxed[T] {
	return Boxed[T]{
		value: x
	}
}

fn show[T](x T) string {
	return wrap[T](x).kind[bool]()
}

fn main() {
	println(show('a'))
	println(show(1))
}
