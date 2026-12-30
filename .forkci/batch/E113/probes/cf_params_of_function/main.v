struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

fn two(k int, name string) string {
	return '${k}${name}'
}

fn main() {
	h := Holder[string]{'q'}
	$for param in two.params {
		f := h.pair[int]
		println(param.name + ' ' + f(1))
	}
	println(two(1, 'x'))
}
