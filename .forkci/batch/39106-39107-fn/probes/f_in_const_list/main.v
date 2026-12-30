struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}


const list = [Point{1, 5}, Point{2, 6}]

fn main() {
	x := Point{2, 0} in list
	println(x)
}
