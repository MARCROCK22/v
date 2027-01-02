import ids

type Id = string

fn (i Id) str() string {
	return 'main ${string(i)}'
}

fn main() {
	b := ids.Box[Id]{
		x: Id('a')
	}
	println(b.x)
	println(b.str().contains('main'))
	c := ids.Box[ids.Id]{
		x: ids.Id(1)
	}
	println(c.x)
}
