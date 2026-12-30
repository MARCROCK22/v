import lib

struct Point {
	x int
	y int
}

struct App {
	p Point
}

fn main() {
	println(lib.fields(App{Point{1, 2}}, App{Point{1, 3}}))
}
