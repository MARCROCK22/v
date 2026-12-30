struct Holder[T] {
	value T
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
		x := s.$(field.name)
		println(field.name + ' ' + x.pair[int](2))
	}
}
