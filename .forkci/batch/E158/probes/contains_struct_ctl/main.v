import units

struct Pos {
mut:
	x int
	y int
}

type MyDegree = Pos

fn main() {
	println(units.find([MyDegree(Pos{1, 2}), MyDegree(Pos{1, 3})], MyDegree(Pos{1, 3})))
}
