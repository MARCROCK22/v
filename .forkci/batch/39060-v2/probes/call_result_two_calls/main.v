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

fn make() Boxed[string] {
	return Boxed[string]{}
}

fn make_int() Boxed[int] {
	return Boxed[int]{}
}

fn main() {
	println(make().kind[bool]() + ' ' + make_int().kind[bool]())
	println(make().kind[int]())
}
