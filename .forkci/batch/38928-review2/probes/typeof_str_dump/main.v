import shapes

fn main() {
	i := shapes.Item{}
	println(typeof(i.shape).name)
	println(i.shape.type_name())
	println('${i.shape}')
	dump(i.shape)
}
