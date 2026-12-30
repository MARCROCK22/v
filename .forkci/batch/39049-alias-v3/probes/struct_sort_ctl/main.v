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
	l := units.sorted([MyDegree(Pos{2, 1}), MyDegree(Pos{3, 1}), MyDegree(Pos{1, 1})])
	println(l.map(Pos(it).x))
}
