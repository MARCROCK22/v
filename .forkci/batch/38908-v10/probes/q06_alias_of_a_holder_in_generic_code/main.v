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

struct Nest[T] {
	inner Holder[T]
}

fn (n Nest[T]) names[U](u U) string {
	return n.inner.names(u) + ' ' + n.inner.names(n.inner.value) + ' ' + name(n.inner.get())
}

fn value_of[H](h H) string {
	return name(h.value) + ' ' + h.names(h.value) + ' ' + h.names(h.get()) + ' ' + name(h.all()[0])
}

fn held_value[T](h Holder[T]) string {
	return name(h.value) + ' ' + h.names(h.value) + ' ' + name(h.all()[0])
}

fn main() {
	println('1 ' + value_of(Holder[Score]{1}))
	println('2 ' + value_of(IdHolder{1}))
	println('3 ' + value_of(IdHolder2{1}))
	println('4 ' + value_of(ScoreHolder{1}))
	println('5 ' + value_of(Holder[int]{1}))
	println('6 ' + held_value(IdHolder{1}))
	println('7 ' + held_value(IdHolder2{1}))
	println('8 ' + held_value(ScoreHolder{1}))
	println('9 ' + Nest[Id]{Holder[Id]{1}}.names(Score(1)))
	println('10 ' + Nest[Score]{Holder[Score]{1}}.names(Id(1)))
	println('11 ' + Nest[int]{Holder[int]{1}}.names(1))
}
