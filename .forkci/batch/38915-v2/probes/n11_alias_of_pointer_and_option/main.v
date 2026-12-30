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

type Ref = &int
type Maybe = ?int

fn refs[U](_ []&U) string {
	return U.name
}

fn ref[U](_ &U) string {
	return U.name
}

fn option[U](_ ?U) string {
	return U.name
}

fn main() {
	x := 1
	r := Holder[Ref]{&x}
	println(ref(r.get()))
	println(refs(r.all()))
	println(name(r.get()))
	m := Maybe(1)
	println(option(m))
}
