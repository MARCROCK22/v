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

fn main() {
	p := Pair[int, string]{1, 'x'}
	f := p.third[int, string, bool]
	println(f(true))
	g := p.two[int, string, bool, f64]
	println(g(true, 1.5))
	h := p.two[bool, f64]
	println(h(true, 1.5))
	k := p.mixed[bool, string]
	println(k(true))
	s := p.swapped[string, int]
	println(s())
	q := Pair[int, int]{1, 2}
	m := q.two[int, int, int, u8]
	println(m(1, 2))
}
