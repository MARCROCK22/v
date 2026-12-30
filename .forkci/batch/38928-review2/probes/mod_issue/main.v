import shapes


fn main() {
	item := shapes.Item{}
	println(item.shape is shapes.Circle)
	println(item.shape.name())
}
