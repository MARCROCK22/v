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

fn main() {
	mut list := [Boxed[int]{1}, Boxed[int]{2}]
	for mut b in list {
		println(b.put[bool](7, true))
	}
	println(list[1].value)
}
