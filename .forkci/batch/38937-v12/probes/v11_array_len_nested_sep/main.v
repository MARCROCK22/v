import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	mut v := m.Box{}.v.clone()
	v[1] << m.Circle{}
	v[1] << m.Circle{ q: 5 }
	println(v[1][1].q)
	println(v[0].len)
	println(Circle{}.z)
}
