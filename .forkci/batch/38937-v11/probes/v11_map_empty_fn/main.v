import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	mut v := m.Box{}.v.clone()
	v['a'] = m.Circle{ q: 5 }
	v['b'] = m.Circle{}
	println(v['a'].q + v['b'].q)
	println(Circle{}.z)
}
