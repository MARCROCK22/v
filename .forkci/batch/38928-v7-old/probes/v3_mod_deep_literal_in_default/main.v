import shapes

fn main() {
	d := shapes.Item{}.deep
	if d is shapes.Box {
		println(d.circle.v)
	}
}
