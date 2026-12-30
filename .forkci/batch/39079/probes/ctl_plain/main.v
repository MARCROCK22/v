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

type Val = Plain | Plains | Other | Point

fn main() {
	v := Val(Plain(1))
	w := Val(Plains([i64(2)]))
	x := Val(Other(Named{3}))
	y := Val(Point{4})
	println(flat('${v} ${w} ${x} ${y}'))
	if v is Plain {
		println('${v} ${v.str()} ${v + 1}')
	}
	if w is Plains {
		println('${w} ${w.len}')
	}
	if x is Other {
		println('${x} ${x.x}')
	}
	o := ?Plain(Plain(5))
	if o != none {
		println('${o} ${o.str()} ${o + 1}')
	}
}
