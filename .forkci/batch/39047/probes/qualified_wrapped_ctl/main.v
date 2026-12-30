import shapes

fn main() {
	mut a := $zero([]shapes.Item)
	a << shapes.Item{}
	println(a[0].n)
	b := $zero(shapes.Item{})
	println(b.n)
	c := $zero(map[string]shapes.Item)
	println(c.len)
	d := $zero([2]shapes.Item)
	println(d[1].n)
	e := $zero(&shapes.Item)
	println(isnil(e))
	f := $zero(?shapes.Item)
	println(f == none)
}
