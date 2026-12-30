struct Holder[T] {
	value T
}

type Boxed[T] = Holder[T]

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	b := Holder[string]{}
	println(b.names[bool](true))
}
