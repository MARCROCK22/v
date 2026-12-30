import shapes

fn main() {
	s := shapes.Outer{}.item.shape
	if s is shapes.Circle {
		println(s.v)
	}
}
