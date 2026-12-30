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

fn (mut h Holder[T]) set[U](x T, _ U) string {
	h.value = x
	return U.name
}

fn main() {
	mut b := Boxed[string]{}
	println(b.set[int]('new', 1))
	println(b.value)
}
