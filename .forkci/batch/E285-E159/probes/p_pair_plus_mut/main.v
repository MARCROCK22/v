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

fn put(mut a Mark, b Mark) {
	a += b
}

fn run(a Mark, b Mark) Mark {
	mut s := a
	put(mut s, b)
	return s
}

fn main() {
	println(show(run(Mark(Pos{1, 2}), Mark(Pos{2, 3}))))
}
