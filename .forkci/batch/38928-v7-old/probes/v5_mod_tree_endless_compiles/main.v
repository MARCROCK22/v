import shapes

fn main() {
	mut i := shapes.Item{}
	i.tree = shapes.Leaf{}
	println(i.tree is shapes.Leaf)
}
