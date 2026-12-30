import shapes

fn main() {
	mut i := shapes.Item{}
	println(i.shape is shapes.Square)
	i.shape = shapes.Square{}
	println(i.shape is shapes.Square)
}
