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

struct Shop[T] {
	box  Boxed[T]
	many []Boxed[T]
}

fn (s Shop[T]) names[U]() string {
	mut out := s.box.kind[U]()
	for b in s.many {
		out += ' ' + b.kind[U]()
	}
	return out + ' ' + s.many[0].names[T](s.box.value)
}

fn main() {
	println(Shop[int]{Boxed[int]{1}, [Boxed[int]{2}]}.names[bool]())
	println(Shop[string]{Boxed[string]{'a'}, [Boxed[string]{'b'}]}.names[u8]())
}
