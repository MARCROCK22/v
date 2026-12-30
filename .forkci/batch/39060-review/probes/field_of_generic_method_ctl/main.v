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

struct Shop[T] {
	box  Holder[T]
	many []Holder[T]
}

fn (s Shop[T]) names[U]() string {
	mut out := s.box.kind[U]()
	for b in s.many {
		out += ' ' + b.kind[U]()
	}
	return out + ' ' + s.many[0].names[T](s.box.value)
}

fn main() {
	println(Shop[int]{Holder[int]{1}, [Holder[int]{2}]}.names[bool]())
	println(Shop[string]{Holder[string]{'a'}, [Holder[string]{'b'}]}.names[u8]())
}
