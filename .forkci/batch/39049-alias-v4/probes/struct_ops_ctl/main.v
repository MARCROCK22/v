import units

struct Pos {
	x int
	y int
}

fn (a Pos) + (b Pos) Pos {
	return Pos{a.x + b.x, a.y + b.y}
}

fn (a Pos) < (b Pos) bool {
	return a.x < b.x
}

type MyDegree = Pos

fn main() {
	println(units.same(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 2})))
	println(units.differ(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 2})))
	println(units.less(MyDegree(Pos{1, 2}), MyDegree(Pos{2, 2})))
	println(Pos(units.add(MyDegree(Pos{1, 2}), MyDegree(Pos{1, 5}))).y)
}
