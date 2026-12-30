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
	list := [Boxed[string]{'a'}, Boxed[string]{'b'}]
	m := {
		'k': Boxed[int]{1}
	}
	println(list.first().kind[bool]())
	println(list[1].kind[bool]())
	println(m['k'].kind[bool]())
	println(Boxed[string](Holder[string]{'c'}).kind[int]())
	println((if list.len > 1 { list[0] } else { list[1] }).kind[int]())
	println(unsafe { list[0] }.kind[u8]())
}
