import shapes

fn main() {
	i := shapes.Item{
		shape: shapes.Shape{}
	}
	println(i.shape.type_name())
}
