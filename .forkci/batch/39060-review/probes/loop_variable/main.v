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
	for b in list {
		println(b.kind[bool]())
	}
	for i, b in list {
		println('${i} ${b.names[int](1)}')
	}
	m := {
		'k': Boxed[f64]{1.5}
	}
	for k, b in m {
		println('${k} ${b.kind[int]()}')
	}
}
