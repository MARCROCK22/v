import shapes

fn main() {
	s := shapes.Item{}.m['x'] or { panic('none') }
	if s is shapes.Circle {
		println(s.v(4))
	}
}
