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

fn main() {
	h := Holder[Score]{1}
	println(h.names(h.value))
	println(h.names(h.get()))
	println(h.names(h.all()[0]))
	println(h.names(h.dict()['a']))
	println(h.names(h.opt() or { Score(2) }))
	println(h.names(*h.ref()))
	for x in h.all() {
		println(h.names(x))
	}
	println(name(h.all()))
	println(name(Score(3)))
	println(name(Number(3)))
	x := h.get()
	println(name(x))
	println(Holder[string]{'a'}.names(h.get()))
}
