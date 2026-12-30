import shapes

struct Mine {
	item shapes.Item
}

const item = shapes.Item{}
const items = [shapes.Item{}]
const outer = Mine{}

fn main() {
	println(item.shape.name())
	println(items[0].shape.name())
	println(outer.item.shape.name())
}
