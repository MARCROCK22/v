import shapes


fn main() {
	a := shapes.HasCount{}
	b := shapes.HasCount{}
	if a.c is shapes.Count {
		println(a.c.id)
	}
	if b.c is shapes.Count {
		println(b.c.id)
	}
	println(shapes.next())
}
