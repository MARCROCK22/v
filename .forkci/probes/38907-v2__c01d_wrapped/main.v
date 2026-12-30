import lib

struct Point {
	x int
	y int
}

fn main() {
	println(lib.wrapped(Point{1, 2}, Point{1, 3}))
}
