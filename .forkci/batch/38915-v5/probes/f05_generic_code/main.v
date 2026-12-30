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

fn in_function[T](o Outer[T]) string {
	return o.names(o.get()) + ' ' + o.names(o.value) + ' ' + o.names[bool](true) + ' ' + name(o.get())
}

fn (o Outer[T]) in_method() string {
	return o.names(o.get()) + ' ' + o.names(o.value) + ' ' + o.names[bool](true) + ' ' + name(o.get())
}

fn in_swapped[A, B](o Swapped[A, B]) string {
	return o.names(o.get()) + ' ' + o.names(o.extra) + ' ' + o.names[A](o.extra)
}

fn main() {
	println(in_function(Outer[Id]{}))
	println(in_function(Outer[Score]{}))
	println(in_function(Outer[Numbers]{}))
	println(in_function(Outer[int]{}))
	println(Outer[Id]{}.in_method())
	println(Outer[Score]{}.in_method())
	println(Outer[Numbers]{}.in_method())
	println(in_swapped(Swapped[string, Id]{}))
	println(in_swapped(Swapped[Id, string]{}))
}
