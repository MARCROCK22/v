import m

struct Circle {
	z string = "mine"
}

fn Circle.unit() Circle {
	return Circle{
		z: "unit"
	}
}

struct Mine {
	box m.Box
}

fn second() {
	b := Mine{}.box
	println(b.v.r)
}

fn main() {
	b := m.Box{}
	println(b.v.r)
	second()
	third(map[string]m.Box{}["q"])
	println(Circle.unit().z)
}

fn third(b m.Box) {
	println(b.v.r)
}
