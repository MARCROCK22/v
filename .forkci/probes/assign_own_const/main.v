struct Info {
mut:
	size  int
	sides []int
}

const shape = Info{1, [1, 2]}

fn main() {
	shape.sides[0] = 3
	println(shape.sides)
}
