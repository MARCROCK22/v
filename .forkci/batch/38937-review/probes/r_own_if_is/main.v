pub struct Circle {
pub:
	r int = 7
}

pub type Shape = Circle | int

const shape = Shape(Circle{})

pub struct Box {
pub:
	k int
	v int = if shape is Circle { shape.r } else { 0 }
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(b.v)
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
