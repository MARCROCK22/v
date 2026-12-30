import shapes

type Thing = shapes.Item | int

struct Uses {
	t Thing = Thing{}
}

fn main() {
	t := Thing{}
	if t is shapes.Item {
		println(t.shape.name())
	}
	println(Uses{}.t is shapes.Item)
}
