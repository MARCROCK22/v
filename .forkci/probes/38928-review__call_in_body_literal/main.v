import shapes

fn main() {
	s := shapes.Shape{}
	if s is shapes.Circle {
		println(s.radius)
	}
}
