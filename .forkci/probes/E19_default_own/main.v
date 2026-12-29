struct Circle {
	radius int = 7
}

struct Square {}

type Shape = Circle | Square

struct Item {
	shape Shape = Shape{}
}

fn main() {
	item := Item{}
	println(item.shape is Circle)
	println(item)
}
