import shapes

fn main() {
	s := shapes.make().shape
	if s is shapes.Circle {
		println(s.v)
	}
}
