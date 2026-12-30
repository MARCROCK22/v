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

struct Box {
	value ?Id
	list  ?[]Id
}

fn opt(n int) ?Id {
	return Id(n)
}

fn main() {
	a := Box{
		value: Id(5)
		list:  [Id(6)]
	}
	if a.value != none {
		println(a.value)
		println('${a.value} ${a.value.str()} ${a.value.hex()} ${a.value.twice()}')
	}
	if a.list != none {
		println('${a.list} ${a.list.str()}')
	}
	mut o := ?Id(none)
	o = Id(7)
	if o != none {
		println('${o} ${o.str()}')
	}
	if o == none {
		println('none')
	} else {
		println('${o} ${o.str()} ${o.hex()}')
	}
	if n := o {
		println('${n} ${n.str()}')
	}
	println(o)
	println(o or { Id(0) })
	println(opt(8) or { Id(0) })
	p := opt(9)
	if p != none {
		println(p)
		println(p.str())
		q := p
		println(q)
	}
	if o != none && o.twice() == 14 {
		println(o)
	}
}
