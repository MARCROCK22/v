import kinds

struct Point {
	x int
}

fn (p Point) str() string {
	return 'point ${p.x}'
}

fn main() {
	c := kinds.Color.blue
	f := c.tag[Point]
	println(f(Point{4}))
}
