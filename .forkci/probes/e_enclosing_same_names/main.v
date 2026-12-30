type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) conv[U]() string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) zero[U]() U {
	return U{}
}

fn b1[T, U](t T, u U) string {
	h := Holder[T]{t}
	return h.names[T, U](u)
}

fn b2[U, T](u U, t T) string {
	h := Holder[U]{u}
	return h.names[U, T](t)
}

fn b3[T, U](t T, u U) string {
	h := Holder[U]{u}
	return h.names[U, T](t) + ' ' + h.names[T](t) + ' ' + h.both[U, T](t) + ' ' + h.both2[T, U](t)
}

fn main() {
	println(b1('s', 1))
	println(b1(1.5, true))
	println(b2('s', 1))
	println(b2(1.5, true))
	println(b3('s', 1))
}
