import units

struct Pos {
mut:
	x int
	y int
}

type Degree = Pos

fn main() {
	println(units.find([Degree(Pos{1, 2}), Degree(Pos{1, 3})], Degree(Pos{1, 3})))
}
