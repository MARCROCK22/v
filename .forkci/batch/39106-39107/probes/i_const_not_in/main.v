struct Point {
	x int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

const found = Point{1} !in [Point{1}]

fn main() {
	println(found)
}
