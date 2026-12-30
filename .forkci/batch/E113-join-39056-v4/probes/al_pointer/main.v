struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) pair[U](t T, u U) string {
	return '${h.value}|${t}|${u}'
}

fn (h Holder[T]) with[U](u U) Holder[U] {
	return Holder[U]{u}
}

fn (h &Holder[T]) by_ref[U](u U) string {
	return '${h.value}&${u}'
}

fn (mut h Holder[T]) set[U](value T, u U) string {
	h.value = value
	return '${h.value}=${u}'
}

type Names = Holder[string]

fn main() {
	n := &Names{'q'}
	f := n.names[int]
	println(f(1))
	g := n.by_ref[int]
	println(g(3))
}
