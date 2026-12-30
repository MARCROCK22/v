type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Key = Id
type Ids = []Id
type Plain = int
type Plains = []int
type Val = string | []Id
type MapVal = int | map[string]Id
type FixVal = int | [2]Id
type AliasVal = int | Ids

struct Box {
	ids  []Id
	by   map[string]Id
	pair [2]Id
	opt  ?[]Id
	list Ids
}

struct Maker {
	make fn () []Id = ids
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (b Box) items() []Id {
	return b.ids
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn rows() [][]Id {
	return [[Id(1)], [Id(2)]]
}

fn alias_rows() []Ids {
	return [Ids([Id(1)])]
}

fn pair() [2]Id {
	return [Id(1), Id(2)]!
}

fn by() map[string]Id {
	return {
		'k': Id(3)
	}
}

fn by_list() map[string][]Id {
	return {
		'k': [Id(3)]
	}
}

fn keyed() map[Id]string {
	return {
		Id(4): 'v'
	}
}

fn nested_map() map[string]map[string]Id {
	return {
		'a': by()
	}
}

fn tags() []Tag {
	return [Tag('t')]
}

fn opt() ?Id {
	return Id(5)
}

fn opts(ok bool) ?[]Id {
	if !ok {
		return none
	}
	return [Id(6)]
}

fn opt_map() ?map[string]Id {
	return by()
}

fn res() ![]Id {
	return [Id(7)]
}

fn both() ([]Id, int) {
	return ids(), 9
}

fn wrap[T](x T) []T {
	return [x, x]
}

fn wrap_map[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn wrap_fixed[T](x T) [2]T {
	return [x, x]!
}

fn wrap_opt[T](x T) ?[]T {
	return [x]
}

fn yes() bool {
	return ids().len > 0
}

fn main() {
	println('0 ${ids()}')
	println('1 ${rows()}')
	println('2 ${alias_rows()}')
	println('3 ${pair()}')
	println('4 ${by()}')
	println('5 ${by_list()}')
	println('6 ${keyed()}')
	println('7 ${nested_map()}')
	println('8 ${tags()}')
	println('9 ${opt()}')
	println('10 ${opts(true)}')
	println('11 ${opts(false)}')
	println('12 ${opt_map()}')
	println('13 ${opts(true) or { [] }}')
	println('14 ${opts(true) or { ids() }}')
	println('15 ${opt_map() or { by() }}')
	println('16 ${(ids())}')
	println('17 ${rows()[0]}')
	println('18 ${by_list()["k"]}')
	println('19 ${ids()[..1]}')
	println('20 ${wrap(Id(1))}')
	println('21 ${wrap[Id](1)}')
	println('22 ${wrap_map(Id(1))}')
	println('23 ${wrap_fixed(Id(1))}')
	println('24 ${wrap_opt(Id(1))}')
	println('25 ${wrap_opt(Id(1)) or { [] }}')
	println('26 ${Holder[Id]{8}.all()}')
	println('27 ${Box{ids: ids()}.items()}')
	println('28 ${Box{ids: ids()}.ids}')
	println('29 ${Box{by: by()}.by}')
	println('30 ${Box{pair: pair()}.pair}')
	println('31 ${Box{list: ids()}.list}')
	println('32 ${Ids(ids())}')
	println('33 ${unsafe { ids() }}')
	println('34 ${if yes() { ids() } else { []Id{} }}')
	println('35 ${if yes() { by() } else { map[string]Id{} }}')
}
