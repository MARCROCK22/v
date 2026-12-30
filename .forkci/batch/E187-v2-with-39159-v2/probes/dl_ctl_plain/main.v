struct Point {
	x int
}
struct Item {
	size int = Point{x: 4}.x
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].size)
}
