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
	n := 2
	$for field in P.fields {
		println(field.name)
		if n == 2 {
			f := h.pair[int]
			println(f(1))
		}
		match n {
			2 {
				f := h.pair[bool]
				println(f(true))
			}
			else {}
		}
		for i in 0 .. n {
			f := h.pair[int]
			println(f(i))
		}
	}
}
