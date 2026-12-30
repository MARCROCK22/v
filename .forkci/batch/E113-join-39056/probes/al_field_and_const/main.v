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

struct Host {
	n    Names
	list []Names
}

const fixed = Names{'c'}

fn main() {
	h := Host{
		n:    Names{'q'}
		list: [Names{'l'}]
	}
	f := h.n.pair[int]
	println(f('t', 1))
	g := h.list[0].pair[int]
	println(g('t', 2))
	k := fixed.pair[int]
	println(k('t', 3))
}
