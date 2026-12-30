import shapes

struct Shape {
	n int
}

fn main() {
	shapes.run(u8(1))
	shapes.run(Shape{2})
}
