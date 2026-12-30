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

fn lists[U](_ [][]U) string {
	return U.name
}

fn option_list[U](_ ?[]U) string {
	return U.name
}

fn holder[U](_ Holder[U]) string {
	return U.name
}

fn main() {
	n := Outer[Numbers]{
		value: [1]
	}
	println(lists(n.all()))
	println(option_list(n.opt()))
	println(n.names(n.get()))
	println(n.names(n.value))
	println(holder(n.Holder))
	i := Swapped[string, Ids]{
		value: [Id(1)]
	}
	println(lists(i.all()))
	println(option_list(i.opt()))
	println(i.names(i.get()))
	println(i.names(i.value))
	println(holder(i.Holder))
	println(name(i.get()[0]))
}
