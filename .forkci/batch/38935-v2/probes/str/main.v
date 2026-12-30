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
	println(ids().str())
	println(rows().str())
	println(alias_rows().str())
	println(pair().str())
	println(by().str())
	println(by_list().str())
	println(keyed().str())
	println(nested_map().str())
	println(tags().str())
	println((ids()).str())
	println(rows()[0].str())
	println(by_list()['k'].str())
	println(ids()[..1].str())
	println(wrap(Id(1)).str())
	println(wrap[Id](1).str())
	println(wrap_map(Id(1)).str())
	println(wrap_fixed(Id(1)).str())
	println(Holder[Id]{8}.all().str())
	println(Box{ids: ids()}.items().str())
	println(Box{ids: ids()}.ids.str())
	println(Box{by: by()}.by.str())
	println(Box{pair: pair()}.pair.str())
	println(Box{list: ids()}.list.str())
	println(Ids(ids()).str())
	println(unsafe { ids() }.str())
	println((opts(true) or { [] }).str())
	println((if yes() { ids() } else { []Id{} }).str())
}
