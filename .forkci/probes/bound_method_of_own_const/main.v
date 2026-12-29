struct Point {
	x int
	y int
}

fn (p Point) sum() int {
	return p.x + p.y
}

struct Info {
	origin Point
}

const shape = Info{Point{1, 2}}

fn main() {
	f := shape.origin.sum
	println(f())
}
