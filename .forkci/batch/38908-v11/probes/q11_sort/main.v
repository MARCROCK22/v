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

fn (h Holder[T]) order[U](u U) int {
	return if U.name == T.name { -int(u) } else { int(u) }
}

fn order_in[T, U](h Holder[T], u U) int {
	return h.order(u)
}

fn sorted_in[T](h Holder[T], values []T) []T {
	return values.sorted(|x, y| order_in(h, x) < order_in(h, y))
}

fn sorted_by_ab[T](h Holder[T], values []T) []T {
	return values.sorted(h.order(a) < h.order(b))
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
	println('1 ' + xs.sorted(h.order(a) < h.order(b)).str())
	println('2 ' + ys.sorted(s.order(a) < s.order(b)).str())
	println('3 ' + ys.sorted(h.order(a) < h.order(b)).str())
	println('4 ' + xs.sorted(|x, y| order_in(h, x) < order_in(h, y)).str())
	println('5 ' + ys.sorted(|x, y| order_in(s, x) < order_in(s, y)).str())
	println('6 ' + xs.sorted(h.order(b) < h.order(a)).str())
	println('7 ' + xs.sorted(h.order(a + a) < h.order(b + b)).str())
	println('8 ' + xs.map(it).sorted(h.order(a) < h.order(b)).str())
	println('9 ' + ys.sorted(|x, y| order_in(h, x) < order_in(h, y)).str())
	println('10 ' + ys.map(it).sorted(|x, y| order_in(s, x) < order_in(s, y)).str())
	println('11 ' + Holder[[]Score]{ys}.value.sorted(|x, y| order_in(s, x) < order_in(s, y)).str())
	println('12 ' + sorted_in(h, xs).str())
	println('13 ' + sorted_in(s, ys).str())
	println('14 ' + sorted_in(Holder[int]{1}, [1, 3, 2]).str())
	println('15 ' + sorted_by_ab(h, xs).str())
	println('16 ' + sorted_by_ab(s, ys).str())
	for _ in 0 .. 1 {
		mut zs := xs.clone()
		zs.sort(|x, y| h.order(x) < h.order(y))
		println('20 ' + zs.str())
	}
	for _ in 0 .. 1 {
		mut zs := ys.clone()
		zs.sort(|x, y| h.order(x) < h.order(y))
		println('21 ' + zs.str())
	}
	for _ in 0 .. 1 {
		mut zs := ys.clone()
		zs.sort(|x, y| s.order(x) < s.order(y))
		println('22 ' + zs.str())
	}
}
