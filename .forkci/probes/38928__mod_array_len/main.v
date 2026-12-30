import shapes


fn main() {
	a := []shapes.Item{len: 2}
	println(a[1].shape.name())
	b := [2]shapes.Item{}
	println(b[1].shape.name())
	c := []shapes.Item{len: 2, init: shapes.Item{n: index}}
	println(c[1].shape.name())
	mut d := []shapes.Item{}
	d << shapes.Item{}
	println(d[0].shape.name())
	e := [shapes.Item{}, shapes.Item{n: 1}]
	println(e[1].shape.name())
}
