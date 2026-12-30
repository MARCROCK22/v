import shapes


fn main() {
	i := shapes.In{}
	println(i.a.map(it.name()))
	println(i.b['a'] or { shapes.Shape(shapes.Square{}) }.name())
	println(i.c.shape.name())
	println(i.d.shape.name())
	println(i.e.name())
	println(i.f.map(it.name()))
}
