import units

struct Pos {
	x int
	y int
}

type MyDegree = Pos

fn main() {
	println(units.has([MyDegree(Pos{1, 2}), MyDegree(Pos{1, 3})], MyDegree(Pos{1, 3})))
}
