import shapes

fn main() {
	s := shapes.Item{}.shape or { panic("none") }
	if s is shapes.Circle {
		println(s.radius)
	}
}
