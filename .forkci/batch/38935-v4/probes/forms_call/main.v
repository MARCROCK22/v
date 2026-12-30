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

type Num = int

fn (n Num) str() string {
	return 'Num(${int(n)})'
}

pub fn check(name string, got string, want string) {
	if got != want {
		println('BAD ${name}: got ${got} want ${want}')
	}
}

fn main() {
	check('0', '${ids()}', "[Id(1), Id(2)]")
	check('0' + 's', (ids()).str(), "[Id(1), Id(2)]")
	check('1', '${rows()}', "[[Id(1)], [Id(2)]]")
	check('1' + 's', (rows()).str(), "[[Id(1)], [Id(2)]]")
	check('2', '${alias_rows()}', "[Ids([Id(1)])]")
	check('2' + 's', (alias_rows()).str(), "[Ids([Id(1)])]")
	check('3', '${pair()}', "[Id(1), Id(2)]")
	check('3' + 's', (pair()).str(), "[Id(1), Id(2)]")
	check('4', '${by()}', "{'k': Id(3)}")
	check('4' + 's', (by()).str(), "{'k': Id(3)}")
	check('5', '${by_list()}', "{'k': [Id(3)]}")
	check('5' + 's', (by_list()).str(), "{'k': [Id(3)]}")
	check('6', '${keyed()}', "{Id(4): 'v'}")
	check('6' + 's', (keyed()).str(), "{Id(4): 'v'}")
	check('7', '${nested_map()}', "{'a': {'k': Id(3)}}")
	check('7' + 's', (nested_map()).str(), "{'a': {'k': Id(3)}}")
	check('8', '${tags()}', "['#t']")
	check('8' + 's', (tags()).str(), "['#t']")
	check('9', '${opts(true)}', "Option([Id(6)])")
	check('10', '${opt_map()}', "Option({'k': Id(3)})")
	check('11', '${opts(true) or { [] }}', "[Id(6)]")
	check('11' + 's', (opts(true) or { [] }).str(), "[Id(6)]")
	check('12', '${rows()[0]}', "[Id(1)]")
	check('12' + 's', (rows()[0]).str(), "[Id(1)]")
	check('13', '${by_list()['k']}', "[Id(3)]")
	check('13' + 's', (by_list()['k']).str(), "[Id(3)]")
	check('14', '${ids()[..1]}', "[Id(1)]")
	check('14' + 's', (ids()[..1]).str(), "[Id(1)]")
	check('15', '${wrap(Id(1))}', "[Id(1), Id(1)]")
	check('15' + 's', (wrap(Id(1))).str(), "[Id(1), Id(1)]")
	check('16', '${wrap[Id](1)}', "[Id(1), Id(1)]")
	check('16' + 's', (wrap[Id](1)).str(), "[Id(1), Id(1)]")
	check('17', '${wrap_map(Id(1))}', "{'k': Id(1)}")
	check('17' + 's', (wrap_map(Id(1))).str(), "{'k': Id(1)}")
	check('18', '${wrap_fixed(Id(1))}', "[Id(1), Id(1)]")
	check('18' + 's', (wrap_fixed(Id(1))).str(), "[Id(1), Id(1)]")
	check('19', '${wrap_opt(Id(1)) or { [] }}', "[Id(1)]")
	check('19' + 's', (wrap_opt(Id(1)) or { [] }).str(), "[Id(1)]")
	check('20', '${Holder[Id]{8}.all()}', "[Id(8)]")
	check('20' + 's', (Holder[Id]{8}.all()).str(), "[Id(8)]")
	check('21', '${Box{ ids: ids() }.items()}', "[Id(1), Id(2)]")
	check('21' + 's', (Box{ ids: ids() }.items()).str(), "[Id(1), Id(2)]")
	check('22', '${Box{ by: by() }.by}', "{'k': Id(3)}")
	check('22' + 's', (Box{ by: by() }.by).str(), "{'k': Id(3)}")
	check('23', '${Box{ pair: pair() }.pair}', "[Id(1), Id(2)]")
	check('23' + 's', (Box{ pair: pair() }.pair).str(), "[Id(1), Id(2)]")
	check('24', '${unsafe { ids() }}', "[Id(1), Id(2)]")
	check('24' + 's', (unsafe { ids() }).str(), "[Id(1), Id(2)]")
	check('25', '${wrap(Tag('t'))}', "['#t', '#t']")
	check('25' + 's', (wrap(Tag('t'))).str(), "['#t', '#t']")
	println('done')
}
