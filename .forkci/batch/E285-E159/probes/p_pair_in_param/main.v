struct Pos {
	x int
	y int
}

type Mark = Pos

fn (a Mark) == (b Mark) bool {
	return a.x == b.x
}

fn (a Mark) < (b Mark) bool {
	return a.x > b.x
}

fn (a Mark) + (b Mark) Mark {
	return Mark(Pos{a.x + b.x, 100})
}

fn show(p Mark) string {
	return '${p.x} ${p.y}'
}

fn has(list []Mark, b Mark) bool {
	return b in list
}

fn run(a Mark, b Mark) bool {
	return has([a], b)
}

fn main() {
	println(run(Mark(Pos{1, 2}), Mark(Pos{1, 3})))
	println(run(Mark(Pos{1, 2}), Mark(Pos{2, 3})))
}
