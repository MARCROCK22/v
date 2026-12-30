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

struct Holder {
mut:
	v Mark
}

fn run(a Mark, b Mark) Mark {
	mut h := Holder{a}
	h.v += b
	return h.v
}

fn main() {
	println(show(run(Mark(Pos{1, 2}), Mark(Pos{2, 3}))))
}
