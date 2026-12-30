module main


struct Box {
	size int
}

fn param(shape Box) int {
	return shape.size
}

fn (shape Box) shape_size() int {
	return shape.size
}

fn (b Box) list() []int {
	return [b.size]
}

fn main() {
	println(param(Box{ size: 5 }))
	println(Box{ size: 6 }.shape_size())
	for n in Box{ size: 7 }.list() {
		print(n)
	}
	println('')
}
