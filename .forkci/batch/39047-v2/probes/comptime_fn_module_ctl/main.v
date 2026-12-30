import shapes

type Value = ?i64 | u8

struct Item {
	a int
	b string
	c bool
}

comptime fn twice(x int) int {
	return x * 2
}

const doubled = twice(4)

fn main() {
	println(doubled)
	println(shapes.sizes(Value(u8(1))))
	println(shapes.sizes('text'))
	println(shapes.fields(Item{}))
	println(shapes.fields(3))
}
