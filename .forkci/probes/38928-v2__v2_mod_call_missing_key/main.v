import shapes

fn main() {
	m := map[string]shapes.Shape{}
	s := m['x']
	if s is shapes.Circle {
		println(s.radius)
	}
}
