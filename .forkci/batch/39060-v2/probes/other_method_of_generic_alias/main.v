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

fn (b Boxed[T]) own[U]() string {
	return 'own ${T.name},${U.name}'
}

fn main() {
	b := Boxed[string]{}
	println(b.own[int]())
}
