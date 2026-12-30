import shapes

fn main() {
	d := shapes.Item{}.deep
	if d is shapes.Holder {
		println(d.circle.radius)
	}
}
