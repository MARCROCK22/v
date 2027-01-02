import ids

type Id = int

fn (i Id) str() string {
	return 'main ${int(i)}'
}

fn main() {
	b := ids.Box[Id]{
		x: Id(4)
	}
	println(b.x)
	println(b.str().contains('main'))
	c := ids.Box[ids.Id]{
		x: ids.Id(1)
	}
	println(c.x)
}
