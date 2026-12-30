import shapes

fn main() {
	a := [2]shapes.Box[int]{init: shapes.Box[int]{index}}
	println(a.len)
	println(a[1].value)
}
