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
	x := ids()
	println(x.filter(it == 1))
	println(x.map(it.str()))
	println(x.map('${it}'))
	println(x.map(it))
	println(x.reverse())
	println(x.sorted())
	println(x.clone())
	println(x.repeat(1))
	println(x.first())
	println(x.map([it]))
	println(x.filter(it.str() == 'Id(1)'))
	println(x.any(it.str() == 'Id(1)'))
	println(x.count(it.str() == 'Id(1)'))
	println(x.filter(it == 1).map(it.str()))
	println(x.map(it).filter(it == 1))
	println('${x.filter(it == 1)}')
	println(x.filter(it == 1).str())
	println(ids().filter(it == 1))
	println(ids().map(it.str()))
	println(ids().map('${it}'))
	println(ids().map(it))
	println(ids().reverse())
	println(ids().sorted())
	println(ids().clone())
	println(ids().repeat(1))
	println(ids().first())
	println(ids().map([it]))
	println(ids().filter(it.str() == 'Id(1)'))
	println(ids().any(it.str() == 'Id(1)'))
	println(ids().count(it.str() == 'Id(1)'))
	println(ids().filter(it == 1).map(it.str()))
	println(ids().map(it).filter(it == 1))
	println('${ids().filter(it == 1)}')
	println(ids().filter(it == 1).str())
	println(wrap(Id(1)).filter(it == 1))
	println(wrap(Id(1)).map(it.str()))
	println(wrap(Id(1)).map('${it}'))
	println(wrap(Id(1)).map(it))
	println(wrap(Id(1)).reverse())
	println(wrap(Id(1)).sorted())
	println(wrap(Id(1)).clone())
	println(wrap(Id(1)).repeat(1))
	println(wrap(Id(1)).first())
	println(wrap(Id(1)).map([it]))
	println(wrap(Id(1)).filter(it.str() == 'Id(1)'))
	println(wrap(Id(1)).any(it.str() == 'Id(1)'))
	println(wrap(Id(1)).count(it.str() == 'Id(1)'))
	println(wrap(Id(1)).filter(it == 1).map(it.str()))
	println(wrap(Id(1)).map(it).filter(it == 1))
	println('${wrap(Id(1)).filter(it == 1)}')
	println(wrap(Id(1)).filter(it == 1).str())
	y := x.filter(it == 1)
	println(y)
	z := x.map(it)
	println('${z}')
	m := by()
	println(m.values())
	println(by().values())
	println(keyed().keys())
	println('${m.values()}')
	println(pair().map(it.str()))
	println(m.clone())
	mut q := ids()
	q << Id(3)
	println(q)
	println(q[1..])
	r := rows()
	println(r.map(it.str()))
	println(rows().map(it.str()))
	println(r.map('${it}'))
	println(rows().map('${it}'))
	println(rows().filter(it.len == 1))
	println(rows().first())
	println(wrap_fixed(Id(1)).map(it.str()))
}
