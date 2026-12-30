import shapes

fn main() {
	println(shapes.sum())
	println(shapes.sum(id: 100))
	println(shapes.sum(shapes.Options{ id: 200 }))
}
