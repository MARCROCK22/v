import shapes

__global item = shapes.Item{}

fn main() {
	s := item.shape
	if s is shapes.Circle {
		println(s.radius)
	}
}
