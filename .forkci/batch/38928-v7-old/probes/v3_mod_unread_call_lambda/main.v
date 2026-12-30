import shapes

fn main() {
	mut i := shapes.Item{}
	i.shape = shapes.Square{}
	println(i.shape is shapes.Square)
	println(i.n)
}
