import shapes

fn main() {
	a := [shapes.size]shapes.Box[int]{init: shapes.Box[int]{index}}
	println(a.len)
	println(a[1].value)
}
