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

fn plain() []Score {
	return [Score(1)]
}

struct Row {
	id    Id
	ids   []Id
	score Score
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
	rows := [Row{1, [Id(2)], 3}]
	println('1 ' + h.all().map(h.names(it))[0])
	println('2 ' + s.all().map(h.names(it))[0])
	println('3 ' + h.all().map(s.names(it))[0])
	println('4 ' + h.all().map(g.names(it))[0])
	println('5 ' + g.all().map(h.names(it))[0])
	println('6 ' + xs.map(h.names(it))[0])
	println('7 ' + ys.map(h.names(it))[0])
	println('8 ' + ys.map(s.names(it))[0])
	println('9 ' + (xs.filter(h.names(it) == 'Id,Id').len).str())
	println('10 ' + (ys.filter(s.names(it) == 'Score,Score').len).str())
	println('11 ' + ys.any(s.names(it) == 'Score,Score').str())
	println('12 ' + ys.all(name(it) == 'Score').str())
	println('13 ' + (ys.count(name(it) == 'Score')).str())
	println('14 ' + (h.all().count(h.names(it) == 'Id,Id')).str())
	println('15 ' + plain().map(s.names(it))[0])
	println('16 ' + (plain().filter(name(it) == 'Score').len).str())
	println('17 ' + xs.map(|x| h.names(x))[0])
	println('18 ' + ys.map(|x| h.names(x))[0])
	println('19 ' + ys.any(|x| name(x) == 'Score').str())
	println('20 ' + (xs.filter(|x| name(x) == 'Id').len).str())
	println('21 ' + (s.all().filter(|x| name(x) == 'Score').len).str())
	println('22 ' + s.all().all(|x| name([x]) == '[]Score').str())
	println('23 ' + (s.all().count(|x| name(x) == 'Score')).str())
	println('24 ' + xss.map(it.map(h.names(it)).join(' '))[0])
	println('25 ' + xss.map(h.names(it))[0])
	println('26 ' + xss.map(item(it))[0])
	println('27 ' + (xss.filter(h.names(it) == 'Id,[]Id').len).str())
	println('28 ' + h.all().map(s.all().map(two(it, h.value))[0])[0])
	println('29 ' + s.all().map(two(it, h.all().map(it)[0]))[0])
	println('30 ' + h.all().map(s.names(it) + ' ' + s.all().map(h.names(it))[0])[0])
	println('31 ' + s.all().map(s.names(it + it))[0])
	println('32 ' + s.all().map(s.names(-it))[0])
	println('33 ' + h.all().map(h.names([it]))[0])
	println('34 ' + s.all().map(s.names([it][0]))[0])
	println('35 ' + h.all().map(h.both(it, s.value))[0])
	println('36 ' + s.all().map(h.both(it, it))[0])
	println('37 ' + s.all().map(mk(it).names(it))[0])
	println('38 ' + s.all().map(take(mut n, it)).map(name(it))[0])
	println('39 ' + rows.map(h.names(it.id))[0])
	println('40 ' + rows.map(h.names(it.score))[0])
	println('41 ' + rows.map(it.ids).map(h.names(it))[0])
	println('42 ' + rows.map(it.ids.map(h.names(it))[0])[0])
	println('43 ' + rows.map(it.score).map(s.names(it))[0])
	println('44 ' + (rows[0].ids.filter(name(it) == 'Id').len).str())
	println('45 ' + s.dict().values().map(s.names(it))[0])
	println('46 ' + s.dict().keys().map(s.names(it))[0])
	println('47 ' + (h.opt() or { h.value }).str())
	println('48 ' + [h.value, 2]!.map(h.names(it))[0])
	println('49 ' + h.all().map(fn [h] (x Id) string {
		return h.names(x)
	})[0])
	println('50 ' + h.all().map(held(mk(it)))[0])
	println('51 ' + s.all().map(name(if c { it } else { s.value }))[0])
	println('52 ' + s.all().map(name(unsafe { it }))[0])
	println('53 ' + s.all().map(it).map(it).map(name(it))[0])
	println('54 ' + s.all().filter(true).reverse().map(name(it))[0])
}
