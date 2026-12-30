import shapes

fn main() {
	l := shapes.Item{}.names
	if l is shapes.List {
		println(l.names)
	}
}
