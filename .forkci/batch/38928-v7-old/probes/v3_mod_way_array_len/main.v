import shapes

fn main() {
	s := []shapes.Item{len: 2}[1].shape
	if s is shapes.Circle {
		println(s.v)
	}
}
