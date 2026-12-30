import shapes

const size = 2

struct Box[T] {
	value T
}

fn main() {
	a := [2]Box[int]{init: Box[int]{index + 1}}
	b := [2]shapes.Box{init: shapes.Box{index + 2}}
	c := [2]shapes.Crate[int]{init: shapes.Crate[int]{index + 3}}
	println(a[1].value)
	println(b[1].n)
	println(c[1].value)
}
