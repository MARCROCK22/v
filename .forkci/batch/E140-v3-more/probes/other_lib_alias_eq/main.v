import lib

struct Point {
	x int
}

fn main() {
	println(lib.f(Point{1}, Point{2}))
}
