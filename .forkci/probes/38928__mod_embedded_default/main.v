import shapes


fn main() {
	println(shapes.Emb{}.shape.name())
	println(shapes.Emb{k: 1}.shape.name())
	println(shapes.Emb{k: 1}.k)
}
