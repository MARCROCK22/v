import shapes

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.style.v)
	}
}
