import shapes

fn main() {
	m := *shapes.Item{}.mark
	if m is shapes.Dot {
		println(m.x)
	}
}
