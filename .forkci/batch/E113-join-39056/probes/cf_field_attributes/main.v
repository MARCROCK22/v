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
	n int    @[one]
	m string @[two; three]
}

fn main() {
	h := Holder[string]{'q'}
	$for field in S.fields {
		$for a in field.attributes {
			f := h.pair[int]
			println(field.name + ' ' + a.name + ' ' + f(1))
		}
	}
}
