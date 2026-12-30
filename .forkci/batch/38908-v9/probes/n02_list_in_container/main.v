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

fn option_list[U](_ ?[]U) string {
	return U.name
}

fn map_list[U](_ map[string][]U) string {
	return U.name
}

fn ref_list[U](_ &[]U) string {
	return U.name
}

fn list_map[U](_ []map[string]U) string {
	return U.name
}

fn option_map[U](_ ?map[string]U) string {
	return U.name
}

fn many[U](x ...[]U) string {
	return '${U.name} ${x.len}'
}

fn (h Holder[T]) method_lists[U](_ [][]U) string {
	return '${T.name},${U.name}'
}

fn main() {
	n := Holder[Numbers]{[1]}
	println(lists(n.all()))
	println(option_list(n.opt()))
	println(map_list(n.dict()))
	println(ref_list(n.ref()))
	println(many(n.get(), n.value))
	println(n.method_lists(n.all()))
	i := Holder[Ids]{[Id(1)]}
	println(lists(i.all()))
	println(option_list(i.opt()))
	println(map_list(i.dict()))
	println(ref_list(i.ref()))
	println(many(i.get(), i.value))
	println(i.method_lists(i.all()))
	t := Holder[Table]{{
		'a': Id(1)
	}}
	println(list_map(t.all()))
	println(option_map(t.opt()))
}
