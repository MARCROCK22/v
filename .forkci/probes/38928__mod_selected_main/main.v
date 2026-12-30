import shapes { Item, Shape }

struct Mine {
	shape Shape = Shape{}
}

fn main() {
	println(Item{}.shape.name())
	println(Item{n: 1}.shape.name())
	println(Mine{}.shape.name())
}
