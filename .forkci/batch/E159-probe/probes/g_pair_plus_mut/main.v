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

fn put[T](mut a T, b T) {
	a += b
}

fn run[T](a T, b T) T {
	mut s := a
	put[T](mut s, b)
	return s
}

fn main() {
	println(show(run(Mark(Pos{1, 2}), Mark(Pos{2, 3}))))
}
