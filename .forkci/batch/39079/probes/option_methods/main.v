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

fn main() {
	mut o := ?Id(Id(1))
	if o != none {
		println(o.twice())
		println(int(o) + 1)
		println(int(o))
		println(typeof(o).name)
	}
	n := ?int(5)
	if n != none {
		println(n.str())
		println(n.hex())
		println(n)
	}
	s := ?string('abc')
	if s != none {
		println(s.len)
		println(s.to_upper())
	}
	t := ?Tag(Tag('x'))
	if t != none {
		println(t.len)
		println(t.to_upper())
	}
}
