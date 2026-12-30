import shapes

fn main() {
	g := shapes.Item{}.group
	if g is shapes.Shape {
		if g is shapes.Circle {
			println(g.radius)
		}
	}
}
