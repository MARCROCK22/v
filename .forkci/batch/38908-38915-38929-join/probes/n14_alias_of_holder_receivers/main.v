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

type IdHolder = Holder[Id]
type ScoreHolder = Holder[Score]
type IdsHolder = Holder[Ids]
type NestedHolder = Holder[IdHolder]

fn lists[U](_ [][]U) string {
	return U.name
}

fn held[U](_ Holder[U]) string {
	return U.name
}

fn held_ref[U](_ &Holder[U]) string {
	return U.name
}

fn held_all[U](_ []Holder[U]) string {
	return U.name
}

fn main() {
	a := IdHolder{
		value: 1
	}
	println(a.names(a.get()) + ' ' + a.names('x') + ' ' + held(a) + ' ' + held_ref(&a) + ' ' + held_all([a]))
	r := &IdHolder{
		value: 2
	}
	println(r.names(r.get()) + ' ' + r.names(r.value) + ' ' + held_ref(r))
	s := ScoreHolder{
		value: 3
	}
	println(s.names(s.get()) + ' ' + held(s))
	i := IdsHolder{
		value: [Id(1)]
	}
	println(i.names(1) + ' ' + lists(i.all()) + ' ' + held(i))
	n := NestedHolder{
		value: a
	}
	println(n.names(1) + ' ' + n.get().names(1) + ' ' + held(n.get()) + ' ' + held_all(n.all()))
}
