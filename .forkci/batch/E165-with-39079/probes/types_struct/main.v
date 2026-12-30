import show

struct Point {
	x int
}

fn (p Point) str() string {
	return 'point ${p.x}'
}

fn main() {
	println(show.text(Point{2}))
	println(show.list(Point{3}))
}
