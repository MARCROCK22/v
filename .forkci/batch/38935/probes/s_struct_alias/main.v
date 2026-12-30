struct Point {
	x int
	y int
}

type Pos = Point

fn (p Pos) str() string {
	return '<${p.x} ${p.y}>'
}

fn (p Pos) norm() int {
	return p.x * p.x + p.y * p.y
}

fn run[T](x T) []T {
	return [x]
}

fn main() {
	p := Pos(Point{3, 4})
	println(run(p))
	x := run(p)
	println(x)
	println(x[0].norm())
	println(run(p)[0].norm())
	for q in x {
		println(q)
	}
}
