struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

struct S {
	a Holder[int]
	b Holder[string]
}

fn main() {
	s := S{Holder[int]{1}, Holder[string]{'q'}}
	$for field in S.fields {
		f := s.$(field.name).pair[int]
		println(field.name + ' ' + f(2))
	}
}
