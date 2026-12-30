import shapes

struct Shape {
	n int
}

fn main() {
	shapes.run()
	h := shapes.Holder[Shape]{
		value: Shape{1}
	}
	$for field in shapes.Shape.fields {
		f := h.names[Shape]
		println(field.name + ' ' + f(Shape{2}))
		g := h.names[shapes.Shape]
		println(g(shapes.Shape{}) == '${sizeof(Shape)},${sizeof(shapes.Shape)}')
	}
}
