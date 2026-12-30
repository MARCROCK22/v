import shapes


fn main() {
	p := &shapes.Item{}
	println(p.shape.name())
	println(shapes.Ref1{}.shape.name())
	println(shapes.Ref2{}.item.shape.name())
	r := &shapes.Ref1{}
	println(r.shape.name())
}
