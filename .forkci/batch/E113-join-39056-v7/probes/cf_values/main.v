struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

enum Color {
	red
	green
}

fn main() {
	h := Holder[string]{'q'}
	$for value in Color.values {
		f := h.pair[int]
		println(value.name + ' ' + f(1))
	}
}
