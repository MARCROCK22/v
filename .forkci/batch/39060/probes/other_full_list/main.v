struct Holder[T] {
	value T
}

fn (h Holder[T]) names[T, U](_ U) string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[string]{}
	println(b.names[string, bool](true))
}
