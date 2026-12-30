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

fn (mut h Holder[T]) put[U](x T, _ U) string {
	h.value = x
	return '${h.value},${U.name}'
}

type Boxed[T] = Holder[T]

fn both() (Boxed[string], Boxed[int]) {
	return Boxed[string]{'a'}, Boxed[int]{1}
}

fn main() {
	a, b := both()
	println(a.kind[bool]())
	println(b.kind[bool]())
}
