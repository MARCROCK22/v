import shapes

fn main() {
	s := shapes.Item{}.shapes[1]
	if s is shapes.Circle {
		println(s.v)
	}
}
