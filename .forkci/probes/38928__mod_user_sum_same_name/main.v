import shapes

type Shape = int | string

struct Circle {
	z string
}

struct Mine {
	shape Shape = Shape{}
	item  shapes.Item
}

fn main() {
	println(shapes.Item{}.shape.name())
	println(Mine{}.shape is int)
	println(Mine{}.item.shape.name())
	println(Shape{} is int)
}
