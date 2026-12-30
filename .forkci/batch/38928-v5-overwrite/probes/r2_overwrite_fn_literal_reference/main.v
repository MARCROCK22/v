import shapes

fn main() {
	mut i := shapes.Item{}
	i.shape = &shapes.Shape(shapes.Square{})
	s := *i.shape
	println(s is shapes.Square)
}
