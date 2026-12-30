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

struct Outer {
	Holder[Id]
	n int
}

struct Wide[T] {
	Holder[T]
	n int
}

fn wide_map[T](w Wide[T]) string {
	return w.all().map(w.names(it))[0]
}

fn wide_filter[T](w Wide[T], want string) int {
	return w.all().filter(w.names(it) == want).len
}

fn main() {
	o := Outer{Holder[Id]{1}, 2}
	w := Wide[Score]{Holder[Score]{1}, 2}
	xs := [Id(1), Id(2)]
	println('1 ' + o.all().map(o.names(it))[0])
	println('2 ' + o.all().any(o.names(it) == 'Id,Id').str())
	println('3 ' + o.all().filter(o.names(it) == 'Id,Id').len.str())
	println('4 ' + xs.map(o.names(it))[1])
	println('5 ' + xs.any(|x| o.names(x) == 'Id,Id').str())
	println('6 ' + w.all().map(w.names(it))[0])
	println('7 ' + w.all().map(o.names(it))[0])
	println('8 ' + w.all().filter(w.names(it) == 'Score,Score').len.str())
	println('9 ' + w.all().map(|x| w.names(x))[0])
	println('10 ' + o.all().map(o.names(it + it))[0])
	println('11 ' + wide_map(w))
	println('12 ' + wide_map(Wide[Id]{Holder[Id]{1}, 2}))
	println('13 ' + wide_filter(w, 'Score,Score').str())
	println('14 ' + wide_filter(Wide[Id]{Holder[Id]{1}, 2}, 'Id,Id').str())
}
