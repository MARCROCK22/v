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

fn change(mut b Boxed[int]) string {
	return b.put[bool](5, true)
}

fn read(b &Boxed[int]) string {
	return b.kind[string]()
}

fn main() {
	mut b := Boxed[int]{1}
	println(change(mut b))
	println(b.value)
	println(read(&b))
}
