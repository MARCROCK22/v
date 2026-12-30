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

struct Plain {
	id    Id
	score Score
	ids   []Id
}

struct Wide[T] {
	value T
	id    Id
}

fn (w Wide[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn f_fixed[T](h Holder[T]) string {
	s := Holder[Score]{3}
	return s.names(h.value) + ' ' + s.names(s.value) + ' ' + h.names(s.value)
}

fn f_alias[T](h Holder[T]) string {
	i := IdHolder{4}
	return i.names(h.value) + ' ' + held(i) + ' ' + i.names(i.get())
}

fn f_literals[T](h Holder[T]) string {
	return h.names(Id(1)) + ' ' + h.names(1) + ' ' + h.names('a') + ' ' + h.names(Score(1))
}

fn f_plain[T](h Holder[T]) string {
	p := Plain{ids: [Id(1)]}
	return name(p.id) + ' ' + h.names(p.score) + ' ' + name(p.ids[0])
}

fn f_own[T](h Holder[T]) string {
	w := Wide[T]{h.value, 2}
	return name(w.id) + ' ' + name(w.value) + ' ' + h.names(w.id) + ' ' + w.names(w.id)
}

fn main() {
	println('fixed int ' + f_fixed(Holder[int]{1}))
	println('fixed Id ' + f_fixed(Holder[Id]{1}))
	println('fixed Score ' + f_fixed(Holder[Score]{1}))
	println('fixed string ' + f_fixed(Holder[string]{'a'}))
	println('alias int ' + f_alias(Holder[int]{1}))
	println('alias Id ' + f_alias(Holder[Id]{1}))
	println('alias Score ' + f_alias(Holder[Score]{1}))
	println('alias string ' + f_alias(Holder[string]{'a'}))
	println('literals int ' + f_literals(Holder[int]{1}))
	println('literals Id ' + f_literals(Holder[Id]{1}))
	println('literals Score ' + f_literals(Holder[Score]{1}))
	println('literals string ' + f_literals(Holder[string]{'a'}))
	println('plain int ' + f_plain(Holder[int]{1}))
	println('plain Id ' + f_plain(Holder[Id]{1}))
	println('plain Score ' + f_plain(Holder[Score]{1}))
	println('plain string ' + f_plain(Holder[string]{'a'}))
	println('own int ' + f_own(Holder[int]{1}))
	println('own Id ' + f_own(Holder[Id]{1}))
	println('own Score ' + f_own(Holder[Score]{1}))
	println('own string ' + f_own(Holder[string]{'a'}))
}
