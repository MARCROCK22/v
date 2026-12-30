import shapes

struct Mine {
	item shapes.Item
}

struct Other {
	mine Mine
}

fn main() {
	s := Mine{}.item.shape
	if s is shapes.Circle {
		println(s.v)
	}
	t := Other{}.mine.item.shape
	if t is shapes.Circle {
		println(t.v)
	}
}
