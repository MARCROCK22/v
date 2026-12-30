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

struct Lists[T] {
	lists [][]T
}

fn (l Lists[T]) name() string {
	return T.name
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Box[T]) item_of_lists[U](_ Lists[U]) string {
	return '${T.name},${U.name}'
}

fn main() {
	h := Holder[Id]{1}
	n := Holder[Numbers]{[1]}
	i := Holder[Ids]{[Id(1)]}
	println(Box{
		item: h.get()
	}.name())
	println(Lists{
		lists: n.all()
	}.name())
	println(Lists{
		lists: i.all()
	}.name())
	println(Box{
		item: h.get()
	}.item_of_lists(Lists{
		lists: i.all()
	}))
}
