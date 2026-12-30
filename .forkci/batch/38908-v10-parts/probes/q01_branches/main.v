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

fn mk[U](value U) Holder[U] {
	return Holder[U]{value}
}

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	println('1 ' + h.names(if c { h.value } else { Id(2) }))
	println('2 ' + h.names(if c { 1 } else { 2 }))
	println('3 ' + g.names(if c { s.value } else { s.get() }))
	println('4 ' + name(if c { s.all()[0] } else { s.value }))
	println('5 ' + two(h.value, if c { s.value } else { Score(5) }))
	println('6 ' + two(if c { h.value } else { Id(3) }, s.get()))
	println('7 ' + g.both(if c { h.value } else { Id(3) }, s.get()))
	println('8 ' + g.names(take(mut n, h.value)))
	println('9 ' + two(take(mut n, s.value), h.value))
	println('10 ' + g.both(take(mut n, s.value), take(mut n, h.get())))
	println('11 ' + name(if c { [h.value] } else { [Id(3)] }))
	println('12 ' + item(if c { h.all() } else { [h.value] }))
	println('13 ' + name(if c { 'a' } else { 'b' }))
	println('14 ' + held(if c { h } else { Holder[Id]{4} }))
	println('15 ' + h.names[Id](if c { h.value } else { Id(2) }))
	println('16 ' + name[Score](if c { s.value } else { Score(2) }))
	println('17 ' + g.names(unsafe { h.value }))
	println('18 ' + g.names(if c { if n.len > 0 { h.value } else { Id(8) } } else { Id(9) }))
	println('19 ' + g.names(if c { x := h.value
			x } else { Id(9) }))
	println('20 ' + g.names(h.opt() or { Id(4) }))
	println('21 ' + g.names(s.opt() or { s.value }))
	println('22 ' + g.names(match n.len { 0 { s.value } 1 { s.get() } else { Score(4) } }))
	println('23 ' + (if c { h } else { Holder[Id]{4} }).names(h.value))
	println('24 ' + mk(if c { h.value } else { Id(2) }).names(s.value))
}
