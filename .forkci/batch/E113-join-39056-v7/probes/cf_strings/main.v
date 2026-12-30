struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

fn main() {
	h := Holder[string]{'q'}
	$for s in 'x y'.split(' ') {
		f := h.pair[int]
		println(s + ' ' + f(1))
	}
}
