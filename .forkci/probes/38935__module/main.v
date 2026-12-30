import ids

type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

fn mine() []Id {
	return [Id('m')]
}

fn main() {
	println(ids.list())
	println(ids.by())
	println(ids.wrap(ids.Id(3)))
	println(ids.wrap(Id('a')))
	println(mine())
	a := ids.list()
	b := ids.wrap(ids.Id(3))
	c := ids.wrap(Id('a'))
	println(a)
	println(b)
	println(c)
	ids.show()
}
