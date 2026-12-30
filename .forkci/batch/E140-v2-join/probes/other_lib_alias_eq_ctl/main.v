import lib

struct MyPoint {
	x int
}

fn main() {
	println(lib.f(MyPoint{1}, MyPoint{2}))
}
