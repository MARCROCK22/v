import shapes

fn main() {
	o := shapes.Gen[shapes.Circle]{}.o
	if o is shapes.Circle {
		println(o.radius)
	}
}
