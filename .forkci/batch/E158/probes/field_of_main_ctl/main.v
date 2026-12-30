import units

type MyDegree = string

struct Room {
	d MyDegree
}

fn main() {
	println(units.same(Room{MyDegree('a')}, Room{MyDegree('a')}))
	println(units.same(Room{MyDegree('a')}, Room{MyDegree('b')}))
}
