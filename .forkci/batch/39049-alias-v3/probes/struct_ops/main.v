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

type Degree = Pos

fn main() {
	println(units.same(Degree(Pos{1, 2}), Degree(Pos{1, 2})))
	println(units.differ(Degree(Pos{1, 2}), Degree(Pos{1, 2})))
	println(units.less(Degree(Pos{1, 2}), Degree(Pos{2, 2})))
	println(Pos(units.add(Degree(Pos{1, 2}), Degree(Pos{1, 5}))).y)
}
