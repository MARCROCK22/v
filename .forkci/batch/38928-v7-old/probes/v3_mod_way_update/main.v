import shapes

fn main() {
	s := shapes.Item{
		...shapes.Item{}
		n: 1
	}.shape
	if s is shapes.Circle {
		println(s.v)
	}
}
