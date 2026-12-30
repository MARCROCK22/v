import shapes

fn main() {
	m := map[string]shapes.Shape{}
	s := m['x'] or { shapes.Shape{} }
	if s is shapes.Circle {
		println(s.radius)
	}
}
