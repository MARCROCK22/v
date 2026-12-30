import shapes

struct Mine {
	shapes.Base
	m int
}

fn main() {
	println(shapes.Emb{}.shape.name())
	println(shapes.Emb{n: 1}.shape.name())
	println(Mine{}.shape.name())
	println(Mine{m: 2}.shape.name())
	println(Mine{k: 2}.shape.name())
	println(shapes.Emb{k: 2}.shape.name())
}
