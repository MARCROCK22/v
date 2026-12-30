import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	mut v := m.Box{}.v.clone()
	for i in 0 .. 20 {
		v << m.Circle{ q: i }
	}
	println(v[19].r + v[19].q)
	println(Circle{}.z)
}
