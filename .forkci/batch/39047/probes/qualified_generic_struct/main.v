import shapes

fn main() {
	a := $zero(shapes.Box[int])
	println(a.n)
	b := $new(shapes.Box[string])
	println(b.n)
	println(b.x.len)
}
