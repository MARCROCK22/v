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

fn show(n Names) {
	f := n.names[int]
	println(f(1))
}

fn show_ref(n &Names) {
	f := n.pair[int]
	println(f('t', 1))
}

fn show_mut(mut n Names) {
	f := n.names[bool]
	println(f(true))
}

fn main() {
	mut n := Names{'q'}
	show(n)
	show_ref(&n)
	show_mut(mut n)
}
