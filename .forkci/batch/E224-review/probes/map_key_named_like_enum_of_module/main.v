import shapes

enum Color {
	cyan
	black
}

struct Holder {
	size int
}

fn main() {
	shapes.show(Holder{5}, Color.black)
}
