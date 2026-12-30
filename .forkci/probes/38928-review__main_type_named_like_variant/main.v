import shapes

struct Circle {
	z string = 'mine'
}

type Mixed = Circle | shapes.Circle

struct Mine {
	m    Mixed = Mixed{}
	item shapes.Item
}

struct Page {
	mine Mine
}

fn main() {
	p := Page{}
	println(p.mine.m is Circle)
	println(p.mine.item.shape is shapes.Circle)
}
