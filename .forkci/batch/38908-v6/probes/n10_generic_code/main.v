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

fn lists[U](_ [][]U) string {
	return U.name
}

fn in_function[T](h Holder[T]) string {
	return name(h.get()) + ' ' + name(h.all()) + ' ' + h.names(h.get()) + ' ' + h.names(h.value)
}

fn lists_in_function[T](h Holder[T]) string {
	return lists(h.all()) + ' ' + name(h.get()[0])
}

fn (h Holder[T]) in_method() string {
	return name(h.get()) + ' ' + h.names(h.get()) + ' ' + h.names(h.all())
}

fn (h Holder[T]) lists_in_method() string {
	return lists(h.all())
}

fn main() {
	println(in_function(Holder[Id]{1}))
	println(in_function(Holder[Score]{1}))
	println(in_function(Holder[int]{1}))
	println(in_function(Holder[Numbers]{[1]}))
	println(lists_in_function(Holder[Numbers]{[1]}))
	println(lists_in_function(Holder[Ids]{[Id(1)]}))
	println(Holder[Id]{1}.in_method())
	println(Holder[Score]{1}.in_method())
	println(Holder[Numbers]{[1]}.lists_in_method())
	println(Holder[Ids]{[Id(1)]}.lists_in_method())
}
