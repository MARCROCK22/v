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

struct Two {
	score Score
	id    Id
}

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	f := fn [s] () string {
		return s.names(s.value)
	}
	mut a := s.value
	a = s.get()
	d := s.all().clone()
	e := s.all().filter(true)
	b, _ := s.pair()
	r := s.ref()
	st := Two{s.value, h.value}
	println('1 ' + f())
	println('2 ' + s.names(a))
	println('3 ' + name(d[0]))
	println('4 ' + name(e[0]))
	println('5 ' + name(e))
	println('6 ' + g.names(b))
	println('7 ' + g.names(*r))
	println('8 ' + g.names(st.score))
	println('9 ' + two(st.score, st.id))
	println('10 ' + name(d.len))
}
