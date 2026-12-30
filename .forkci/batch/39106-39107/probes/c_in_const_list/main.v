struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}


const list = [Point{1, 5}, Point{2, 6}]

const x = Point{2, 0} in list

fn main() {
	println(x)
}
