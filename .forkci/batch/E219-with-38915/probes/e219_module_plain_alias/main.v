import shapes

struct Mine {
	shapes.LabelAlias
}

fn main() {
	println(Mine{}.show())
}
