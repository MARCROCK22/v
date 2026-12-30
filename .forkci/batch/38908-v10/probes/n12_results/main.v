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

fn run() !string {
	h := Holder[Id]{1}
	n := Holder[Numbers]{[1]}
	return name(h.res()!) + ' ' + h.names(h.res()!) + ' ' + name(n.res()!) + ' ' + lists([n.res()!])
}

fn run_option() ?string {
	h := Holder[Id]{1}
	n := Holder[Numbers]{[1]}
	return name(h.opt()?) + ' ' + h.names(h.opt()?) + ' ' + name(n.opt()?) + ' ' + lists([n.opt()?])
}

fn main() {
	println(run() or { 'error' })
	println(run_option() or { 'none' })
}
