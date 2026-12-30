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

fn main() {
	h := Holder[string]{'q'}
	$for field in P.fields {
		$if field.typ is int {
			f := h.pair[int]
			println(f(1))
		} $else {
			f := h.pair[string]
			println(f('s'))
		}
		$if field.name == 'b' {
			g := h.pair[u8]
			println(g(7))
		}
	}
}
