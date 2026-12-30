import shapes

fn main() {
	o := shapes.Item{}.o
	if o is shapes.Circle {
		println(o.radius)
	}
}
