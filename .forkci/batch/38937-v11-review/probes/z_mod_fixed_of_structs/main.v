import m

struct Circle {
	z int = 1
}

fn main() {
	mut b := m.Box{}
	println(b.v[1].q)
	println(Circle{}.z)
}
