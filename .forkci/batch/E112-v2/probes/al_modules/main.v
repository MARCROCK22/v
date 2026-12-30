import shapes

struct Shape {
	n int
}

type Mine = shapes.Holder[Shape]
type Theirs = shapes.Names

fn main() {
	shapes.run()
	s := shapes.Shapes{
		value: shapes.Shape{'q'}
	}
	f := s.names[Shape]
	println(f(Shape{1}) == '${sizeof(shapes.Shape)},${sizeof(Shape)}')
	m := Mine{
		value: Shape{1}
	}
	g := m.names[shapes.Shape]
	println(g(shapes.Shape{}) == '${sizeof(Shape)},${sizeof(shapes.Shape)}')
	t := Theirs(shapes.Names{
		value: 'q'
	})
	h := t.names[u16]
	println(h(1) == '${sizeof(string)},2')
}
