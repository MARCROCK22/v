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

fn many[U](us ...U) string {
	return '${U.name} ${us.len}'
}

fn same[U](u U) U {
	return u
}

struct Row {
	name string
}

fn (h Holder[T]) same[U](u U) U {
	return u
}

fn main() {
	h := Holder[Id]{1}
	s := Holder[Score]{2}
	g := Holder[string]{'q'}
	c := h.value == 1
	mut n := []int{}
	n << 0
	for _ in 0 .. 1 {
		x := h.names(if c { h.value } else { Id(2) })
		println('1 ' + x)
	}
	for _ in 0 .. 1 {
		mut x := ''
		x = s.names(if c { s.value } else { Score(2) })
		println('2 ' + x)
	}
	for _ in 0 .. 1 {
		mut x := []string{}
		x << h.names(if c { h.value } else { Id(2) })
		println('3 ' + x[0])
	}
	for _ in 0 .. 1 {
		x := Row{
			name: s.names(if c { s.value } else { Score(2) })
		}
		println('4 ' + x.name)
	}
	for _ in 0 .. 1 {
		x := [h.names(if c { h.value } else { Id(2) })]
		println('5 ' + x[0])
	}
	for _ in 0 .. 1 {
		x := {
			'a': g.names(if c { s.value } else { Score(2) })
		}
		println('6 ' + x['a'])
	}
	for _ in 0 .. 1 {
		x := if h.names(if c { h.value } else { Id(2) }) == 'Id,Id' { 'yes' } else { 'no' }
		println('7 ' + x)
	}
	for _ in 0 .. 1 {
		x := name(h.same(if c { s.value } else { Score(2) }))
		println('8 ' + x)
	}
	for _ in 0 .. 1 {
		x := name(same(if c { h.value } else { Id(2) }))
		println('9 ' + x)
	}
	for _ in 0 .. 1 {
		x := mk(if c { h.value } else { Id(2) }).names(s.value)
		println('10 ' + x)
	}
	for _ in 0 .. 1 {
		x := mk(if c { s.value } else { Score(2) }).names(if c { h.value } else { Id(2) })
		println('11 ' + x)
	}
	for _ in 0 .. 1 {
		x := g.names(mk(if c { s.value } else { Score(2) }).value)
		println('12 ' + x)
	}
	for _ in 0 .. 1 {
		x := h.names[Id](if c { h.value } else { Id(2) })
		println('13 ' + x)
	}
	for _ in 0 .. 1 {
		x, y := h.names(if c { h.value } else { Id(2) }), name(if c { s.value } else { Score(2) })
		println('14 ' + x + ' ' + y)
	}
	for _ in 0 .. 1 {
		x := match h.names(if c { h.value } else { Id(2) }) {
			'Id,Id' { 'yes' }
			else { 'no' }
		}
		println('15 ' + x)
	}
	for _ in 0 .. 1 {
		x := two(take(mut n, s.value), if c { h.value } else { Id(2) })
		println('16 ' + x)
	}
	for _ in 0 .. 1 {
		x := g.both(if c { h.value } else { Id(2) }, if c { s.value } else { Score(2) })
		println('17 ' + x)
	}
	for _ in 0 .. 1 {
		x := h.names(match n.len {
			1 { h.get() }
			else { h.value }
		})
		println('18 ' + x)
	}
	for _ in 0 .. 1 {
		x := many(if c { h.value } else { Id(2) }, h.value)
		println('19 ' + x)
	}
	for _ in 0 .. 1 {
		x := held(if c { s } else { Holder[Score]{4} })
		println('20 ' + x)
	}
	for _ in 0 .. 1 {
		x := h.names(h.opt() or { Id(3) })
		println('21 ' + x)
	}
	for _ in 0 .. 1 {
		x := h.names(if c { 1 } else { 2 })
		y := g.names(if c { 'a' } else { 'b' })
		println('22 ' + x + ' ' + y)
	}
	for _ in 0 .. 1 {
		x := h.names(if c { h.value } else { Id(2) }).len
		println('23 ' + x.str())
	}
	for _ in 0 .. 1 {
		assert h.names(if c { h.value } else { Id(2) }) == 'Id,Id'
		x := '${h.names(if c { h.value } else { Id(2) })}'
		println('24 ' + x)
	}
}
