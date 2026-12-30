struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

@[attribute]
struct One {}

@[attribute]
struct Two {}

@[attribute]
struct Three {}

struct S {
	n int    @[One]
	m string @[Two; Three]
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
