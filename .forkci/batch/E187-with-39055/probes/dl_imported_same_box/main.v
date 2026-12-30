import shapes

struct Box[T] {
	name  string
	value T
}
fn same[T](value T) T {
	return value
}
fn main() {
	println(same(1))
	println(Box{name: 'b', value: 2}.name)
	items := map[string]shapes.Item{}
	println(items['a'].size)
}
