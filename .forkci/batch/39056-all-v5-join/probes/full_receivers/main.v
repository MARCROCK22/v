struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) echo[U](u U) U {
	return u
}

struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) third[C](_ C) string {
	return '${A.name}/${B.name}/${C.name}'
}

fn (p Pair[A, B]) two[C, D](_ C, _ D) string {
	return '${A.name}/${B.name}/${C.name}/${D.name}'
}

fn (p Pair[A, B]) mixed[C, B](_ C) string {
	return '${A.name}/${B.name}/${C.name}'
}

fn (p Pair[A, B]) swapped[B, A]() string {
	return '${A.name}/${B.name}'
}

struct Row[T] {
	items T
}

fn (r Row[[]T]) with[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (r Row[map[K]V]) entry[U](_ U) string {
	return '${K.name},${V.name},${U.name}'
}

struct Wrap[T] {
	Holder[T]
}

fn on_param[A](mut h Holder[A], p &Holder[A], a A) {
	f := h.names[A, int]
	println(f(1))
	g := p.names[A, A]
	println(g(a))
}

fn in_generic_with_the_same_names[T, U](t T, u U) {
	h := Holder[T]{t}
	f := h.names[T, U]
	println(f(u))
	k := Holder[U]{u}
	g := k.names[U, T]
	println(g(t))
}

fn main() {
	mut h := Holder[string]{'q'}
	on_param(mut h, &h, 'x')
	in_generic_with_the_same_names(1, 'x')
	in_generic_with_the_same_names('x', 1.5)
}
