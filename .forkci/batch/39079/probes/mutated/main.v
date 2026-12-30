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

struct Box {
mut:
	v Val
}

fn main() {
	mut v := Val(Id(1))
	if mut v is Id {
		println(v)
		println('${v}')
	}
	mut b := Box{Val(Id(2))}
	if b.v is Id {
		println(b.v)
		println('${b.v} ${b.v.str()}')
	}
	if mut b.v is Id {
		println('${b.v}')
	}
	mut l := [Val(Id(3))]
	if l[0] is Id {
		println(l[0])
	}
	for mut e in l {
		if e is Id {
			println('${e}')
		}
	}
}
