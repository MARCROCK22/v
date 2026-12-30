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

fn other() {
	$for field in P.fields {
		h := Holder[bool]{true}
		f := h.pair[int]
		println(field.name + ' ' + f(1))
	}
}

fn main() {
	other()
	{
		h := Holder[int]{5}
		$for field in P.fields {
			f := h.pair[int]
			println(field.name + ' ' + f(2))
		}
	}
	h := Holder[string]{'q'}
	$for field in P.fields {
		f := h.pair[int]
		println(field.name + ' ' + f(3))
	}
	other()
}
