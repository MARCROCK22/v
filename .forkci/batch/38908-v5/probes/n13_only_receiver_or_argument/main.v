type Id = int
type Number = int
type Score = Number
type Numbers = []int
type Ids = []Id
type Table = map[string]Id

struct Box[T] {
	item T
}

type IntBox = Box[int]
type IdBox = Box[Id]
type IdBox2 = IdBox

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) opt() ?T {
	return h.value
}

fn (h Holder[T]) res() !T {
	return h.value
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

fn (h Holder[T]) dict() map[string]T {
	mut m := map[string]T{}
	m['a'] = h.value
	return m
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

struct Two[A, B] {
	a A
	b B
}

fn (t Two[A, B]) three[C](_ C) string {
	return '${A.name},${B.name},${C.name}'
}

fn (t Two[A, B]) four[C, D](_ C, _ D) string {
	return '${A.name},${B.name},${C.name},${D.name}'
}

fn (h Holder[T]) maybe[U](u U) ?U {
	return u
}

fn hold[U](u U) Holder[U] {
	return Holder[U]{u}
}

fn main() {
	h := Holder[Id]{1}
	println(h.names(h.maybe(h.value) or { Id(2) }))
	println(hold(h.get()).names('x'))
	println(hold(hold(h.get()).get()).names(hold(1.5).get()))
	t := Two[string, Score]{'a', 2}
	println(t.three(1.5))
	println(t.three(t.b))
	println(t.four(t.a, t.b))
	println(t.four(t.b, t.a))
	u := Two[Numbers, string]{[1], 'a'}
	println(u.four(u.b, u.a))
	println(u.four(u.a, u.b))
}
