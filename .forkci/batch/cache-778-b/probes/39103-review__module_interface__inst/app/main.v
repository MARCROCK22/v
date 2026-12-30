import shapes

fn main() {
	println(shapes.shape(5).area())
	for s in shapes.shapes_of(6) {
		println(s.area())
	}
}
