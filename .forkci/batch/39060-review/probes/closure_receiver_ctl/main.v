struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

fn (mut h Holder[T]) put[U](x T, _ U) string {
	h.value = x
	return '${h.value},${U.name}'
}

fn main() {
	b := Holder[string]{'a'}
	f := fn [b] () string {
		return b.kind[bool]()
	}
	println(f())
	g := fn (x Holder[int]) string {
		return x.kind[bool]()
	}
	println(g(Holder[int]{1}))
	println([Holder[int]{1}].map(it.kind[u8]()))
	println([Holder[int]{1}].map(|x| x.kind[u16]()))
}
