import shapes


fn main() {
	other := shapes.Item{n: 1, shape: shapes.Square{}}
	println(shapes.Item{...other}.shape.name())
	println(shapes.Item{...other, n: 3}.shape.name())
	fresh := shapes.Item{}
	println(shapes.Item{...fresh, n: 3}.shape.name())
}
