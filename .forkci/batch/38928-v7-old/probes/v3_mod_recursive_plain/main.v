import shapes

fn main() {
	e := shapes.Item{}.e
	if e is shapes.Pair {
		println(e.n)
	}
}
