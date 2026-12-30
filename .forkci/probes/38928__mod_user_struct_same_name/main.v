import shapes

struct Shape {
	z int = 9
}

struct Mine {
	shape Shape
	item  shapes.Item
}

fn main() {
	println(shapes.Item{}.shape.name())
	println(Mine{}.shape.z)
	println(Mine{}.item.shape.name())
}
