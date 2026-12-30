import lib

struct Point {
	name string
}

fn main() {
	println(lib.same(Point{'a'}, Point{'a'}))
	println(lib.same(Point{'a'}, Point{'b'}))
}
