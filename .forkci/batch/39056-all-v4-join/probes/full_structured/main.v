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

fn run[A](a A) {
	r := Row[map[string]A]{{
		'k': a
	}}
	f := r.entry[map[string]A, bool]
	println(f(true))
	h := Holder[Holder[A]]{Holder[A]{a}}
	g := h.echo[Holder[A], A]
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
	r := Row[map[string]int]{{
		'k': 1
	}}
	f := r.entry[map[string]int, bool]
	println(f(true))
}
