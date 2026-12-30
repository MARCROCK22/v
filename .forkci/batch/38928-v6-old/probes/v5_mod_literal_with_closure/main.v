import shapes

const size = 9

fn twice(n int) int {
	return n * 100 + size
}

fn use() int {
	return twice(1)
}

fn main() {
	s := shapes.Item{}.shape
	if s is shapes.Circle {
		println(s.v)
	}
	println(shapes.Item{}.cb())
	println(shapes.Item{}.other)
}
