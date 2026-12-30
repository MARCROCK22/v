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


fn show(list []Id) {
	println(list)
	println('${list}')
}

fn show_mut(mut list []Id) {
	list << Id(3)
	println(list)
	println('${list}')
	println(list.str())
}

fn show_ptr(list &[]Id) {
	println(list)
	println('${list}')
	println(list.str())
}

fn show_all(lists ...[]Id) {
	println(lists)
	println('${lists}')
}

fn main() {
	show(ids())
	mut list := ids()
	show_mut(mut list)
	show_ptr(&list)
	show_all(ids())
	if found := opts(true) {
		println(found)
		println('${found}')
	}
	for row in rows() {
		println(row)
		println('${row}')
	}
	for k, v in by_list() {
		println('${k} ${v}')
		println(v)
	}
	o := opts(true)
	if o != none {
		println(o)
		println('${o}')
	}
	f := ids
	println(f())
	println('${f()}')
	println(f().str())
	maker := Maker{}
	println(maker.make())
	println('${maker.make()}')
	p := &list
	println(p)
	println('${p}')
	println(p.str())
	println(*p)
	a, b := both()
	println('${a} ${b}')
	w := match b {
		9 { ids() }
		else { []Id{} }
	}
	println(w)
	println('${w}')
	print(ids())
	println('')
	println('a' + ids().str())
}
