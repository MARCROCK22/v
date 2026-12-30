import shapes

fn main() {
	c := shapes.Item{}.c
	if c is shapes.Once {
		println(c.n)
	}
}
