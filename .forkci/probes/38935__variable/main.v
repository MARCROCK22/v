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
	v0 := ids()
	println('0 ${v0}')
	println(v0)
	println(v0.str())
	v1 := rows()
	println('1 ${v1}')
	println(v1)
	println(v1.str())
	v2 := alias_rows()
	println('2 ${v2}')
	println(v2)
	println(v2.str())
	v3 := pair()
	println('3 ${v3}')
	println(v3)
	println(v3.str())
	v4 := by()
	println('4 ${v4}')
	println(v4)
	println(v4.str())
	v5 := by_list()
	println('5 ${v5}')
	println(v5)
	println(v5.str())
	v6 := keyed()
	println('6 ${v6}')
	println(v6)
	println(v6.str())
	v7 := nested_map()
	println('7 ${v7}')
	println(v7)
	println(v7.str())
	v8 := tags()
	println('8 ${v8}')
	println(v8)
	println(v8.str())
	v9 := opt()
	println('9 ${v9}')
	println(v9)
	v10 := opts(true)
	println('10 ${v10}')
	println(v10)
	v11 := opts(false)
	println('11 ${v11}')
	println(v11)
	v12 := opt_map()
	println('12 ${v12}')
	println(v12)
	v13 := opts(true) or { [] }
	println('13 ${v13}')
	println(v13)
	println(v13.str())
	v14 := opts(true) or { ids() }
	println('14 ${v14}')
	println(v14)
	println(v14.str())
	v15 := opt_map() or { by() }
	println('15 ${v15}')
	println(v15)
	println(v15.str())
	v16 := (ids())
	println('16 ${v16}')
	println(v16)
	println(v16.str())
	v17 := rows()[0]
	println('17 ${v17}')
	println(v17)
	println(v17.str())
	v18 := by_list()['k']
	println('18 ${v18}')
	println(v18)
	println(v18.str())
	v19 := ids()[..1]
	println('19 ${v19}')
	println(v19)
	println(v19.str())
	v20 := wrap(Id(1))
	println('20 ${v20}')
	println(v20)
	println(v20.str())
	v21 := wrap[Id](1)
	println('21 ${v21}')
	println(v21)
	println(v21.str())
	v22 := wrap_map(Id(1))
	println('22 ${v22}')
	println(v22)
	println(v22.str())
	v23 := wrap_fixed(Id(1))
	println('23 ${v23}')
	println(v23)
	println(v23.str())
	v24 := wrap_opt(Id(1))
	println('24 ${v24}')
	println(v24)
	v25 := wrap_opt(Id(1)) or { [] }
	println('25 ${v25}')
	println(v25)
	println(v25.str())
	v26 := Holder[Id]{8}.all()
	println('26 ${v26}')
	println(v26)
	println(v26.str())
	v27 := Box{ids: ids()}.items()
	println('27 ${v27}')
	println(v27)
	println(v27.str())
	v28 := Box{ids: ids()}.ids
	println('28 ${v28}')
	println(v28)
	println(v28.str())
	v29 := Box{by: by()}.by
	println('29 ${v29}')
	println(v29)
	println(v29.str())
	v30 := Box{pair: pair()}.pair
	println('30 ${v30}')
	println(v30)
	println(v30.str())
	v31 := Box{list: ids()}.list
	println('31 ${v31}')
	println(v31)
	println(v31.str())
	v32 := Ids(ids())
	println('32 ${v32}')
	println(v32)
	println(v32.str())
	v33 := unsafe { ids() }
	println('33 ${v33}')
	println(v33)
	println(v33.str())
	v34 := if yes() { ids() } else { []Id{} }
	println('34 ${v34}')
	println(v34)
	println(v34.str())
	v35 := if yes() { by() } else { map[string]Id{} }
	println('35 ${v35}')
	println(v35)
	println(v35.str())
}
