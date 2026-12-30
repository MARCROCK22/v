struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

struct P {
	a int
	b string
}

enum Color {
	red
	green
}

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		$for value in Color.values {
			f := h.pair[int]
			println(field.name + ' ' + value.name + ' ' + f(1))
		}
		g := h.pair[bool]
		println(g(true))
	}
}
