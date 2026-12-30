import shapes

fn main() {
	i := shapes.Item{
		shape: shapes.Square{}
	}
	println(i.shape is shapes.Square)
}
