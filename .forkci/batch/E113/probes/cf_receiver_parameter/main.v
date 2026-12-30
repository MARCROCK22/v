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

fn show(h Holder[string]) {
	$for field in P.fields {
		f := h.pair[int]
		println(field.name + ' ' + f(1))
	}
}

fn show_ref(h &Holder[string]) {
	$for field in P.fields {
		f := h.pair[int]
		println(field.name + ' ' + f(2))
	}
}

fn show_mut(mut h Holder[string]) {
	$for field in P.fields {
		f := h.pair[int]
		println(field.name + ' ' + f(3))
	}
}

fn main() {
	mut h := Holder[string]{'q'}
	show(h)
	show_ref(&h)
	show_mut(mut h)
}
