import units

struct Pos {
	x int
	y int
}

fn (a Pos) == (b Pos) bool {
	return a.x == b.x
}

type MyDegree = Pos

fn main() {
	println(units.same(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 2})))
	println(units.same(MyDegree(Pos{1, 2}), MyDegree(Pos{2, 2})))
	println(units.differ(MyDegree(Pos{1, 2}), MyDegree(Pos{2, 2})))
}
