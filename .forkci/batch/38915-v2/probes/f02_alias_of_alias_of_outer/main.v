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

struct Outer[T] {
	Holder[T]
}

struct Swapped[A, B] {
	Holder[B]
	extra A
}

type IdOuter = Outer[Id]
type Again = IdOuter

fn main() {
	o := Again{}
	println(o.names(true))
	println(o.names[bool](true))
	println(o.names(o.get()))
	println(o.names(o.value))
	r := &Again{}
	println(r.names(true))
	println(r.names[bool](true))
}
