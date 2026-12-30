import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	mut v := m.Box{}.v.clone()
	v[1]['x'] = 4
	println(v[1]['x'])
	println(v[0].len)
	println(Circle{}.z)
}
