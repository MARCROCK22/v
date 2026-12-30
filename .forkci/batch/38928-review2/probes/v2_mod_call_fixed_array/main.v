import shapes

fn main() {
	s := shapes.Item{}.list[1]
	if s is shapes.Circle {
		println(s.radius)
	}
}
