import lib

struct Point {
	x int
	y int
}

fn main() {
	println(Point{5, 6}.y)
	println(lib.run())
}
