import shapes

fn main() {
	s := shapes.Item{}.list[0]
	if s is shapes.Circle {
		println(s.radius)
	}
}
