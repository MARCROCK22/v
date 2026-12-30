import m

struct Circle {
	z string = "mine"
}

fn Circle.unit() Circle {
	return Circle{
		z: "unit"
	}
}

fn use1() {
	b := m.Box1{}
	println(b.v(4))
}

fn use2() {
	b := m.Box2{}
	println(b.v(4))
}

fn use3() {
	b := m.Box3{}
	println(b.v(4))
}

fn use4() {
	b := m.Box4{}
	println(b.v(4))
}

fn main() {
	use1()
	use2()
	use3()
	use4()
	println(Circle.unit().z)
}
