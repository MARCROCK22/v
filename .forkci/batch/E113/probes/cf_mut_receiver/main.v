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

fn (mut h Holder[T]) set[U](value T, u U) string {
	h.value = value
	return '${h.value}=${u}'
}

fn main() {
	mut h := Holder[string]{'q'}
	$for field in P.fields {
		f := h.set[int]
		println(f(field.name, 1))
	}
}
