import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	v := m.Box{}.v
	println(v.len)
	println(v[1].r + v[1].q)
	println(Circle{}.z)
}
