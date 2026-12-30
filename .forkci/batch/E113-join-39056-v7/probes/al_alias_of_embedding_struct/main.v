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

struct Outer {
	Holder[string]
	n int
}

type Out = Outer

fn main() {
	o := Out{
		Holder: Holder[string]{'q'}
		n:      1
	}
	f := o.names[int]
	println(f(1))
	g := o.pair[int]
	println(g('t', 1))
}
