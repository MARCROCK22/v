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
	v0 := ids()
	check('0', '${v0}', "[Id(1), Id(2)]")
	check('0' + 's', v0.str(), "[Id(1), Id(2)]")
	v1 := rows()
	check('1', '${v1}', "[[Id(1)], [Id(2)]]")
	check('1' + 's', v1.str(), "[[Id(1)], [Id(2)]]")
	v2 := alias_rows()
	check('2', '${v2}', "[Ids([Id(1)])]")
	check('2' + 's', v2.str(), "[Ids([Id(1)])]")
	v3 := pair()
	check('3', '${v3}', "[Id(1), Id(2)]")
	check('3' + 's', v3.str(), "[Id(1), Id(2)]")
	v4 := by()
	check('4', '${v4}', "{'k': Id(3)}")
	check('4' + 's', v4.str(), "{'k': Id(3)}")
	v5 := by_list()
	check('5', '${v5}', "{'k': [Id(3)]}")
	check('5' + 's', v5.str(), "{'k': [Id(3)]}")
	v6 := keyed()
	check('6', '${v6}', "{Id(4): 'v'}")
	check('6' + 's', v6.str(), "{Id(4): 'v'}")
	v7 := nested_map()
	check('7', '${v7}', "{'a': {'k': Id(3)}}")
	check('7' + 's', v7.str(), "{'a': {'k': Id(3)}}")
	v8 := tags()
	check('8', '${v8}', "['#t']")
	check('8' + 's', v8.str(), "['#t']")
	v9 := opts(true)
	check('9', '${v9}', "Option([Id(6)])")
	v10 := opt_map()
	check('10', '${v10}', "Option({'k': Id(3)})")
	v11 := opts(true) or { [] }
	check('11', '${v11}', "[Id(6)]")
	check('11' + 's', v11.str(), "[Id(6)]")
	v12 := rows()[0]
	check('12', '${v12}', "[Id(1)]")
	check('12' + 's', v12.str(), "[Id(1)]")
	v13 := by_list()['k']
	check('13', '${v13}', "[Id(3)]")
	check('13' + 's', v13.str(), "[Id(3)]")
	v14 := ids()[..1]
	check('14', '${v14}', "[Id(1)]")
	check('14' + 's', v14.str(), "[Id(1)]")
	v15 := wrap(Id(1))
	check('15', '${v15}', "[Id(1), Id(1)]")
	check('15' + 's', v15.str(), "[Id(1), Id(1)]")
	v16 := wrap[Id](1)
	check('16', '${v16}', "[Id(1), Id(1)]")
	check('16' + 's', v16.str(), "[Id(1), Id(1)]")
	v17 := wrap_map(Id(1))
	check('17', '${v17}', "{'k': Id(1)}")
	check('17' + 's', v17.str(), "{'k': Id(1)}")
	v18 := wrap_fixed(Id(1))
	check('18', '${v18}', "[Id(1), Id(1)]")
	check('18' + 's', v18.str(), "[Id(1), Id(1)]")
	v19 := wrap_opt(Id(1)) or { [] }
	check('19', '${v19}', "[Id(1)]")
	check('19' + 's', v19.str(), "[Id(1)]")
	v20 := Holder[Id]{8}.all()
	check('20', '${v20}', "[Id(8)]")
	check('20' + 's', v20.str(), "[Id(8)]")
	v21 := Box{ ids: ids() }.items()
	check('21', '${v21}', "[Id(1), Id(2)]")
	check('21' + 's', v21.str(), "[Id(1), Id(2)]")
	v22 := Box{ by: by() }.by
	check('22', '${v22}', "{'k': Id(3)}")
	check('22' + 's', v22.str(), "{'k': Id(3)}")
	v23 := Box{ pair: pair() }.pair
	check('23', '${v23}', "[Id(1), Id(2)]")
	check('23' + 's', v23.str(), "[Id(1), Id(2)]")
	v24 := unsafe { ids() }
	check('24', '${v24}', "[Id(1), Id(2)]")
	check('24' + 's', v24.str(), "[Id(1), Id(2)]")
	v25 := wrap(Tag('t'))
	check('25', '${v25}', "['#t', '#t']")
	check('25' + 's', v25.str(), "['#t', '#t']")
	println('done')
}
