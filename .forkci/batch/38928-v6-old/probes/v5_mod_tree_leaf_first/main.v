import shapes

fn main() {
	n := shapes.Node{}
	println(n.items)
	println(n.left is shapes.Leaf)
}
