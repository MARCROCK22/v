import shapes


fn main() {
	e := shapes.E1{}
	println([e.a, e.b, e.c, e.d, e.e].map(it.name()))
}
