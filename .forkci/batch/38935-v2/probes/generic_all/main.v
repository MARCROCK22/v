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

fn texts[T](x T, one string, two string, by string) {
	list := wrap(x)
	check('list', '${list}', two)
	check('list s', list.str(), two)
	check('call', '${wrap(x)}', two)
	check('call s', wrap(x).str(), two)
	check('opt', '${wrap_opt(x)}', 'Option(${one})')
	check('or', '${wrap_opt(x) or { [] }}', one)
	check('fixed', '${wrap_fixed(x)}', two)
	check('filter', '${wrap(x).filter(it == x)}', two)
	check('reverse', '${wrap(x).reverse()}', two)
	check('reverse s', wrap(x).reverse().str(), two)
	check('clone', '${list.clone()}', two)
	m := wrap_map(x)
	check('map', '${m} ${wrap_map(x)}', '${by} ${by}')
	check('map s', m.str(), by)
	check('values', '${m.values()} ${wrap_map(x).values()}', '${one} ${one}')
	check('if', '${if list.len > 0 { wrap(x) } else { []T{} }}', two)
	check('if s', (if list.len > 0 { wrap(x) } else { []T{} }).str(), two)
	if found := wrap_opt(x) {
		check('guard', '${found} ${found.str()}', '${one} ${one}')
	}
	value := if found := wrap_opt(x) { '${found}' } else { '' }
	check('guard value', value, one)
	for row in [wrap(x)] {
		check('loop', '${row}', two)
	}
	box := Holder[T]{x}
	check('method', '${box.all()} ${box.all().str()}', '${one} ${one}')
	println(wrap(x))
	println(if list.len > 0 { wrap(x) } else { []T{} })
}

fn main() {
	texts(1, "[1]", "[1, 1]", "{'k': 1}")
	texts(Id(1), "[Id(1)]", "[Id(1), Id(1)]", "{'k': Id(1)}")
	texts(Num(1), "[Num(1)]", "[Num(1), Num(1)]", "{'k': Num(1)}")
	texts(Tag('t'), "['#t']", "['#t', '#t']", "{'k': '#t'}")
	texts('s', "['s']", "['s', 's']", "{'k': 's'}")
	texts(Plain(1), "[1]", "[1, 1]", "{'k': 1}")
	println('done')
}
