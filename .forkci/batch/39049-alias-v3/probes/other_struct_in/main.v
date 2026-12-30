import units

struct Pos {
	x int
	y int
}

type Degree = Pos

fn main() {
	println(units.has([Degree(Pos{1, 2}), Degree(Pos{1, 3})], Degree(Pos{1, 3})))
}
