struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}



fn main() {
	x := (Point{1, 0} in [Point{1, 5}])
	println(x)
}
