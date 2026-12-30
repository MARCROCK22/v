import shapes

fn main() {
	i := shapes.Item{}
	a := i.a
	b := i.b
	if a is shapes.Node {
		println(a.items)
	}
	if b is shapes.Node {
		println(b.items)
	}
}
