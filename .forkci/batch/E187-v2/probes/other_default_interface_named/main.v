interface Shape {
	area() int
}
struct Box[T] {
	value T
}
fn (b Box[T]) area() int {
	return 4
}
struct Item {
	shape Shape = Box[int]{value: 1}
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	items := map[string]Item{}
	println(items['a'].shape.area())
}
