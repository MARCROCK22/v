import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		l := s.look
		if l is shapes.Style {
			println(l.v)
		}
	}
}
