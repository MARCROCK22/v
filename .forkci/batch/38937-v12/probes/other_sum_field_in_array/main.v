struct Circle {
	r int = 7
}

type Shape = Circle | int

struct Item {
	shape Shape
}

fn main() {
	println(Item{}.shape is Circle)
	println([]Item{len: 2}[1].shape is Circle)
	println([2]Item{}[1].shape is Circle)
}
