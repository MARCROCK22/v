import shapes

fn main() {
	s := shapes.Item{}.part.shape
	if s is shapes.Circle {
		println(s.v(4))
	}
}
