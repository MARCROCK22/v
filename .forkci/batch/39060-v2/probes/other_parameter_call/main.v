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

fn show[T](h Holder[T]) string {
	return T.name
}

fn make() Boxed[string] {
	return Boxed[string]{}
}

fn main() {
	println(show(make()))
}
