type Id = int
type Names = []string

fn main() {
	a := $zero(Id.unaliased_typ)
	println(a + 1)
	b := $zero(Names.element_type)
	println(b.len)
	c := $zero(Names.typ)
	println(c.len)
}
