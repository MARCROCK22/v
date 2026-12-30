import units

struct Pos {
	x int
}

type Place = Pos

type Name = Place

fn main() {
	println(units.same(Name(Pos{1}), Name(Pos{1})))
}
