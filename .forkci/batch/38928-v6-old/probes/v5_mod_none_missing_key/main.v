import shapes

fn main() {
	s := map[string]shapes.Item{}['x'].shape
	if s is shapes.Circle {
		println(s.v)
	}
}
