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

type Value = bool | int | string

fn of_match[T](h Holder[T], v Value) string {
	return match v {
		int, string { h.names(h.value) }
		else { 'no' }
	}
}

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	xs := [Id(1), Id(3), Id(2)]
	ys := [Score(1), Score(3), Score(2)]
	xss := [xs, [Id(4)]]
	v := Value('q')
	println('1 ' + []string{len: 2, init: h.names(h.value)}[1])
	println('2 ' + []string{len: 2, init: h.names(h.value + Id(index))}[1])
	println('3 ' + []string{len: 2, init: s.names(s.value + s.value + Score(index))}[1])
	println('4 ' + []string{len: 2, init: h.names(Id(index))}[1])
	println('5 ' + []string{len: 2, init: h.names(index)}[1])
	println('6 ' + []string{len: 2, init: h.names(xs[index])}[1])
	println('7 ' + []string{len: 2, init: s.names(-ys[index])}[1])
	println('8 ' + [2]string{init: s.names(s.value)}[1])
	println('9 ' + [2]string{init: s.names(ys[index] + ys[index])}[1])
	println('10 ' + match v {
		int, string { s.names(s.value + s.value) }
		else { 'no' }
	})
	println('11 ' + match v {
		int, string { h.names(xs[0]) + s.names(-s.value) }
		else { 'no' }
	})
	println('12 ' + match v {
		int, string { s.all().map(s.names(it))[0] }
		else { 'no' }
	})
	println('13 ' + of_match(h, v))
	println('14 ' + of_match(s, 3))
}
