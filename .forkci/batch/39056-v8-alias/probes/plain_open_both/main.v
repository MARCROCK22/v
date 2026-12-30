import shapes

struct Box {
	value int
}

fn (b Box) owner[U](_ U) string {
	return 'main plain ${U.name}'
}

fn main() {
	println(shapes.value_of(Box{1}))
	println(shapes.value_of(shapes.Box{1}))
}
