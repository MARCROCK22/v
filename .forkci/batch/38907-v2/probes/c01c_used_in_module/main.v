import lib

struct Point {
	x int
	y int
}

fn main() {
	println(lib.own(lib.Has{}, lib.Has{}))
	println(lib.same(Point{1, 2}, Point{1, 3}))
}
