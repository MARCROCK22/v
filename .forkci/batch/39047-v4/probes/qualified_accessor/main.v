import shapes

fn main() {
	a := $zero(shapes.Id.unaliased_typ)
	println(a + 1)
	b := $zero(shapes.Names.element_type)
	println(b.len)
	c := $zero(shapes.Names.typ)
	println(c.len)
}
