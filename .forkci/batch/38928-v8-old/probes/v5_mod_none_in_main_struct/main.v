import shapes

struct Mine {
	shape shapes.Shape
}

fn main() {
	s := Mine{}.shape
	if s is shapes.Circle {
		println(s.v)
	}
}
