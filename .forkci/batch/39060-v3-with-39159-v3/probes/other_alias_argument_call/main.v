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

type Name = string

fn make() Boxed[Name] {
	return Boxed[Name]{}
}

fn main() {
	println(make().kind[bool]())
}
