struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

type Value = int | string

fn main() {
	h := Holder[string]{'q'}
	$for v in Value.variants {
		f := h.pair[int]
		println(typeof(v.typ).name + ' ' + f(1))
	}
}
