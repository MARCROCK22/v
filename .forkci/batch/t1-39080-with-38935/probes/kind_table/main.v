type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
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

type Level = u8

fn (l &Level) str() string {
	return 'level ${int(*l)}'
}

type Rate = f64

fn (r Rate) str() string {
	return '${f64(r)}%'
}

type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

type Refs = []int

fn (r &Refs) str() string {
	return '${r.len} refs'
}

type Table = map[string]int

fn (t Table) str() string {
	return '${t.len} rows'
}

type Pair = [2]int

fn (p Pair) str() string {
	return 'pair ${p[0]}'
}

struct Point {
	x int
}

type Spot = Point

fn (s Spot) str() string {
	return 'spot ${s.x}'
}

type Place = Point

fn (p &Place) str() string {
	return 'place ${p.x}'
}

@[assert_continues]
fn check() {
	a := Table({
		'a': 1
	})
	assert a == Table(map[string]int{})
	b := Table(map[string]int{})
	assert a == b
	assert [a] == [b, a]
}

fn main() {
	check()
	println('done')
}
