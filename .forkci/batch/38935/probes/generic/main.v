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


fn texts[T](x T) {
	list := wrap(x)
	println(list)
	println('${list} ${wrap(x)} ${wrap_opt(x)} ${wrap_opt(x) or { [] }} ${wrap_map(x)} ${wrap_fixed(x)}')
	println(wrap(x).str())
	println(wrap(x).map(it.str()))
	println(wrap(x).filter(it == x))
	println(wrap(x).reverse())
	m := wrap_map(x)
	println(m)
	println('${m}')
	println(m.values())
	println(if list.len > 0 { wrap(x) } else { []T{} })
	if found := wrap_opt(x) {
		println('${found}')
	}
	box := Holder[T]{x}
	println(box.all())
	println('${box.all()}')
}

type Num = int

fn (n Num) str() string {
	return 'Num(${int(n)})'
}

fn main() {
	texts(1)
	texts(Id(1))
	texts(Num(1))
	texts('s')
	texts(Tag('t'))
	texts(Plain(1))
}
