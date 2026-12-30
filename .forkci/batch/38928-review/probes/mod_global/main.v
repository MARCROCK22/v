import shapes

__global one = shapes.Item{}
__global two shapes.Item
__global three = &shapes.Item{}

fn main() {
	println(one.shape.name())
	println(two.shape.name())
	println(three.shape.name())
}
