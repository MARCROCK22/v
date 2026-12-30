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

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	for x in s.all() {
		println('1 ' + s.names(x))
	}
	for k, x in s.dict() {
		println('2 ' + k + name(x))
	}
	if x := s.opt() {
		println('3 ' + s.names(x) + name(x))
	}
	println('4 ' + s.all().map(s.names(it)).join(''))
	println('5 ' + s.all().map(name(it)).join(''))
	println('6 ' + s.all().filter(name(it) == 'Score').len.str())
	println('7 ' + s.all().any(s.names(it) == 'Score,Score').str())
	println('8 ' + s.all().map(|v| s.names(v)).join(''))
	println('9 ' + name([s.value, Score(3)]))
	println('10 ' + name({
		'a': s.value
	}))
	println('11 ' + name(s.all().clone()[0]))
	println('12 ' + name(s.all().filter(true)[0]))
	println('13 ' + name(s.all().first()))
	println('14 ' + g.names(s.all()[0..1]))
	println('15 ' + name(s.all().map(it)))
	println('16 ' + name(h.all().map(Score(it))))
}
