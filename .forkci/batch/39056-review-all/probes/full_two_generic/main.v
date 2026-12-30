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

fn run[C, A](c C, a A) {
	p := Pair[A, C]{a, c}
	f := p.third[A, C, bool]
	println(f(true))
	g := p.two[A, C, C, A]
	println(g(c, a))
	h := p.two[C, A]
	println(h(c, a))
	k := p.mixed[bool, C]
	println(k(true))
	s := p.swapped[C, A]
	println(s())
}

fn main() {
	run('s', 1)
	run(1.5, u8(1))
}
