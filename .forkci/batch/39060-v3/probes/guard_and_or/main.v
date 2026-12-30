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

fn find(ok bool) ?Boxed[string] {
	if ok {
		return Boxed[string]{'a'}
	}
	return none
}

fn main() {
	if b := find(true) {
		println(b.kind[bool]())
	}
	b := find(false) or { Boxed[string]{'c'} }
	println(b.names[int](1))
	m := {
		'k': Boxed[int]{1}
	}
	if x := m['k'] {
		println(x.kind[string]())
	}
}
