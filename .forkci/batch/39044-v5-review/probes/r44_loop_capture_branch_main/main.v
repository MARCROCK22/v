struct Point {
mut:
	x int
}

struct Box {
	p Point
}

interface Named {
	name() string
}

fn (p Point) name() string {
	return 'p${p.x}'
}

fn (p Point) next() int {
	return p.x + 1
}

fn number(p Point) int {
	return p.x
}

fn same[T](v T) T {
	return v
}

fn main() {
	mut points := [Point{
		x: 1
	}]
	for mut p in points {
		f := fn [p] () int {
			q := if p.x == 1 { p } else { Point{} }
			return q.x
		}
		println(f())
	}
}
