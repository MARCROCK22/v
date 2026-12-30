struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}


const point = Point{1, 0}

fn main() {
	x := match point {
		Point{1, 5} { 'one' }
		else { 'none' }
	}
	println(x)
}
