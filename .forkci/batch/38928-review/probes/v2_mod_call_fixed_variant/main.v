import shapes

fn main() {
	r := shapes.Item{}.row
	if r is [2]shapes.Circle {
		println(r[1].radius)
	}
}
