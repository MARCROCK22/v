import shapes


fn main() {
	mut i := shapes.Item{}
	mut j := shapes.Item{}
	if mut i.shape is shapes.Circle {
		i.shape = shapes.Circle{radius: 3}
	}
	println(i.shape.name())
	println(j.shape.name())
	j.shape = shapes.Square{}
	println(j.shape.name())
	println(shapes.Item{} == shapes.Item{})
}
