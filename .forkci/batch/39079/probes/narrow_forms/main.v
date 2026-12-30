type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

fn (i Id) hex() string {
	return 'own hex'
}

fn (i Id) twice() int {
	return int(i) * 2
}

fn (mut i Id) grow() {
	i = Id(int(i) + 1)
}

type Key = Id

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Letter = rune

fn (l Letter) str() string {
	return 'letter ${rune(l)}'
}

type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

type Table = map[string]int

fn (t Table) str() string {
	return '${t.len} rows'
}

type Pair = [2]int

fn (p Pair) str() string {
	return 'pair ${p[0]}'
}

type Plain = i64
type Plains = []i64

struct Point {
	x int
}

type Spot = Point

fn (s Spot) str() string {
	return 'spot ${s.x}'
}

struct Named {
	x int
}

fn (n Named) str() string {
	return 'named ${n.x}'
}

type Other = Named

type Ref = i16

fn (r &Ref) str() string {
	return 'ref ${int(*r)}'
}

fn flat(s string) string {
	return s.replace('\n', ' ')
}

type Val = string | Id

fn kind(v Val) string {
	return match v {
		Id { v.str() }
		string { v }
	}
}

fn main() {
	v := Val(Id(1))
	if v !is Id {
		return
	}
	println(v)
	w := Val(Id(2))
	println(if w is Id { '${w}' } else { '-' })
	if w is Id && w.twice() == 4 {
		println('${w} ${w.hex()}')
	}
	x := w as Id
	println(x)
	println(w as Id)
	if w is Id {
		y := w
		println(y)
		println(y.str())
		println([y])
		println('${int(w)}')
	}
	for z in [Val(Id(3)), Val('s')] {
		if z is Id {
			println('${z}')
		}
	}
	println(kind(Val(Id(4))))
}
