import shapes

fn main() {
	s := shapes.Shape(shapes.Item{}.shape)
	if s is shapes.Circle {
		println(s.v)
	}
}
