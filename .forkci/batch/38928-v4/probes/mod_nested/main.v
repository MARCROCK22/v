import shapes

struct Mine {
	item  shapes.Item
	outer shapes.Outer2
}

fn main() {
	println(shapes.Outer{}.inner.shape.name())
	println(shapes.Outer2{}.inner.shape.name())
	println(shapes.Outer2{}.outer.inner.shape.name())
	println(Mine{}.item.shape.name())
	println(Mine{}.outer.outer.inner.shape.name())
}
