struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}



const x = Point{1, 0} !in [Point{1, 5}, Point{2, 6}]

fn main() {
	println(x)
}
