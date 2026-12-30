import shapes


fn main() {
	i := shapes.In{}
	println(i.a[1].shape.name())
	println(i.b[33].shape.name())
}
