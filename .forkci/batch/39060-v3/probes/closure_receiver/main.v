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

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[string]{'a'}
	f := fn [b] () string {
		return b.kind[bool]()
	}
	println(f())
	g := fn (x Boxed[int]) string {
		return x.kind[bool]()
	}
	println(g(Boxed[int]{1}))
	println([Boxed[int]{1}].map(it.kind[u8]()))
	println([Boxed[int]{1}].map(|x| x.kind[u16]()))
}
