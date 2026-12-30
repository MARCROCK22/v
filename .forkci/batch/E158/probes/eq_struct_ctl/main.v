import units

struct Pos {
mut:
	x int
	y int
}

type MyDegree = Pos

fn main() {
	println(units.same(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 2})))
	println(units.same(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 3})))
}
