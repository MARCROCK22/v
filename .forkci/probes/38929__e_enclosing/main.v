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

fn a1[A](a A) string {
	h := Holder[A]{a}
	return h.names[A, int](1)
}

fn a2[A](a A) string {
	h := Holder[int]{1}
	return h.names[int, A](a)
}

fn a3[A](a A) string {
	h := Holder[int]{1}
	return h.names[A](a)
}

fn a4[A](a A) string {
	h := Holder[A]{a}
	return h.names[A, A](a)
}

fn a5[A](a A) string {
	h := Holder[[]A]{[a]}
	return h.names[[]A, map[string]A]({'k': a})
}

fn main() {
	println(a1('s'))
	println(a1(1.5))
	println(a2('s'))
	println(a2(1.5))
	println(a3('s'))
	println(a4('s'))
	println(a4(true))
	println(a5('s'))
	println(a5(1))
}
