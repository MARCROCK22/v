module main

import lib

struct Point {
	x int
}

struct Settings {
	point Point = Point{
		x: 5
	}
	double fn (int) int = fn (n int) int {
		return n * 2
	}
}

fn main() {
	settings := lib.make[Settings]()
	println(settings.point.x)
	println(settings.double(4))
	println(lib.Point{}.name)
}
