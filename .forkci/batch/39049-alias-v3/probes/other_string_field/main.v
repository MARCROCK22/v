import units

type Degree = string

struct Room {
	d Degree
}

fn main() {
	println(units.same(Room{Degree('a')}, Room{Degree('a')}))
	println(units.same(Room{Degree('a')}, Room{Degree('b')}))
}
