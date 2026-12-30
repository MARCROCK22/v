struct Point {
	x int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

fn main() {
	found := Point{1} in [Point{1}]
	println(found)
}
