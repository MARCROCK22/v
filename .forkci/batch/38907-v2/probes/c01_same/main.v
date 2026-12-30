import lib

struct Point {
	x int
	y int
}

fn main() {
	println(lib.same(Point{1, 2}, Point{1, 2}))
	println(lib.same(Point{1, 2}, Point{1, 3}))
	println(lib.differ(Point{1, 2}, Point{1, 3}))
}
