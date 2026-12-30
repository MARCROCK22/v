struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

@[first; second]
struct S {
	n int
}

fn main() {
	h := Holder[string]{'q'}
	$for a in S.attributes {
		f := h.pair[int]
		println(a.name + ' ' + f(1))
	}
}
