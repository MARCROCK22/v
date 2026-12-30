import units

struct Pos {
mut:
	x int
	y int
}

type Degree = Pos

fn main() {
	println(units.same(Degree(Pos{1, 2}), Degree(Pos{1, 2})))
	println(units.same(Degree(Pos{1, 2}), Degree(Pos{1, 3})))
}
