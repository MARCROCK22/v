import m

struct Circle {
	z string = "mine"
}

fn Circle.unit() Circle {
	return Circle{
		z: "unit"
	}
}

fn main() {
	println(m.radius())
	println(Circle.unit().z)
}
