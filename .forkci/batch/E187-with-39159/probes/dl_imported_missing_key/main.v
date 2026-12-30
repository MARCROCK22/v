import shapes

struct Point {
	name string
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(Point{name: 'p'}.name)
	items := map[string]shapes.Item{}
	println(items['a'].size)
}
