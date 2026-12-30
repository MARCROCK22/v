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

fn (h Holder[T]) both[U, W](_ U, _ W) string {
	return '${T.name},${U.name},${W.name}'
}

fn (h Holder[T]) pair() (T, string) {
	return h.value, 'p'
}

fn two[U, W](_ U, _ W) string {
	return '${U.name},${W.name}'
}

fn item[U](_ []U) string {
	return U.name
}

fn held[U](_ Holder[U]) string {
	return U.name
}

fn take[U](mut n []int, u U) U {
	n << 1
	return u
}

type IdHolder = Holder[Id]
type IdHolder2 = IdHolder
type ScoreHolder = Holder[Score]

fn pick[U](a U, _ U) string {
	return U.name
}

fn many[U](us ...U) string {
	return '${U.name} ${us.len}'
}

fn wide(x i64) string {
	return x.str()
}

fn same[U](u U) U {
	return u
}

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	println('1 ' + pick(if c { 5 } else { 6 }, i64(7)))
	println('2 ' + pick(i64(7), if c { 5 } else { 6 }))
	println('3 ' + pick(if c { h.value } else { Id(2) }, 7))
	println('4 ' + pick(7, h.value))
	println('5 ' + pick(h.value, 7))
	println('6 ' + many(h.value, h.get()))
	println('7 ' + many(if c { h.value } else { Id(2) }, h.value))
	println('8 ' + many(...h.all()))
	println('9 ' + wide(same(if c { 5 } else { 6 })))
	println('10 ' + wide(same(5)))
	println('11 ' + wide(same(h.value)))
	x := i64(same(if c { h.value } else { Id(2) }))
	println('12 ' + x.str())
	println('13 ' + g.names(if c { 1.5 } else { f32(2) }))
	println('14 ' + g.names(if c { u8(1) } else { 2 }))
	println('15 ' + g.names(if c { h.value } else { 2 }))
	println('16 ' + g.names(if c { 2 } else { h.value }))
	println('17 ' + g.names(-h.value))
	println('18 ' + g.names(h.value + h.value))
	println('19 ' + g.names(h.value * 2))
	println('20 ' + g.names(2 * h.value))
	println('21 ' + name(typeof(h.value).name))
	println('22 ' + name(h.value == 1))
	println('23 ' + name(sizeof(h.value)))
}
