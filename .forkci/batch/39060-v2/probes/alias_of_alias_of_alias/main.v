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

type Again[T] = Boxed[T]
type Third[T] = Again[T]

fn main() {
	b := Third[string]{}
	println(b.kind[bool]())
}
