import shapes

fn main() {
	i := shapes.Both{}
	println(i.named.name())
	println(i.shape is shapes.Circle)
}
