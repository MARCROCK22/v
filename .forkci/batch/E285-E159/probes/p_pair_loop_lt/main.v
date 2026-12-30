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

fn run(a Mark, b Mark) bool {
	mut found := a
	for item in [b] {
		if item < found {
			found = item
			return true
		}
	}
	return false
}

fn main() {
	println(run(Mark(Pos{1, 2}), Mark(Pos{1, 3})))
	println(run(Mark(Pos{1, 2}), Mark(Pos{2, 3})))
}
