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

struct Keep[A] {
	f fn (A) string = unsafe { nil }
}

fn take(f fn (int) string) string {
	return f(7)
}

fn run[A](a A) {
	h := Holder[string]{'q'}
	println(take(h.names[string, int]))
	k := Keep[A]{
		f: h.names[string, A]
	}
	println(k.f(a))
	f := h.names[string, A]
	g := fn [f, a] [A]() string {
		return f(a)
	}
	println(g())
	t := spawn f(a)
	println(t.wait())
	fs := [h.names[string, A], h.names[A]]
	println(fs[0](a) == fs[1](a))
	println(h.names[string, A](a) == f(a))
}

fn main() {
	run(1.5)
	run('s')
}
