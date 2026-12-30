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

fn first[U](x [][]U) U {
	return x[0][0]
}

fn first_of_option[U](x ?[]U, d U) U {
	y := x or { return d }
	return y[0]
}

fn first_of_map[U](x map[string][]U) U {
	return x['a'][0]
}

fn item[U](x &Box[U]) U {
	return x.item
}

fn first_item[U](x []Box[U]) U {
	return x[0].item
}

fn item_of_option[U](x ?Box[U], d U) U {
	y := x or { return d }
	return y.item
}

fn main() {
	n := Holder[Numbers]{[1]}
	i := Holder[Ids]{[Id(2)]}
	println('${first(n.all())} ${first(i.all())} ${first([[3]])} ${first([[Id(4)]])}')
	println('${first_of_option(n.opt(), 5)} ${first_of_option(i.opt(), Id(5))} ${first_of_option([6], 5)}')
	println('${first_of_map(n.dict())} ${first_of_map(i.dict())}')
	b := Holder[IntBox]{Box[int]{7}}
	c := Holder[IdBox]{Box[Id]{8}}
	println('${item(b.ref())} ${item(c.ref())} ${item(&Box[int]{9})}')
	println('${first_item(b.all())} ${first_item(c.all())}')
	println('${item_of_option(b.opt(), 0)} ${item_of_option(c.opt(), Id(0))}')
	println(name(first(i.all())) + ' ' + name(item(c.ref())) + ' ' + name(first(n.all())))
}
