import shapes

fn main() {
	s := shapes.first.shape
	if s is shapes.Circle {
		println(s.radius)
	}
}
