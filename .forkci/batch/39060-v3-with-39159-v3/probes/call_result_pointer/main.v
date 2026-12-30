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

fn make_ref() &Boxed[string] {
	return &Boxed[string]{}
}

fn main() {
	println(make_ref().kind[bool]())
}
