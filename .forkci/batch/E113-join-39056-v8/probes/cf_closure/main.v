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
		name := field.name
		g := fn [h, name] () string {
			f := h.pair[int]
			return name + ' ' + f(1)
		}
		println(g())
	}
}
