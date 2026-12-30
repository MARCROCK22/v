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

fn ref[U](_ &U) string {
	return U.name
}

fn option[U](_ ?U) string {
	return U.name
}

fn list[U](_ []U) string {
	return U.name
}

fn dict[U](_ map[string]U) string {
	return U.name
}

fn main() {
	h := Holder[Id]{1}
	println(ref(h.ref()))
	println(ref(&h.value))
	println(option(h.get()))
	println(option(h.opt()))
	println(list(h.all()))
	println(dict(h.dict()))
	n := Holder[Numbers]{[1]}
	println(ref(n.ref()))
	println(option(n.get()))
	println(option(n.opt()))
	println(list(n.all()))
	println(list(n.get()))
	println(dict(n.dict()))
	b := Holder[IntBox]{Box[int]{1}}
	println(ref(b.ref()))
	println(option(b.opt()))
	println(list(b.all()))
}
