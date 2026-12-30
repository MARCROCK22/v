import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.v)
	}
	println(shapes.Item{}.cb())
}
