import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	mut v := m.Box{}.v.clone()
	v << m.Circle{}
	v << m.Circle{}
	println(v[1].q)
	println(Circle{}.z)
}
