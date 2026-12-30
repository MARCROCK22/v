import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	println(m.Box{}.v[1].q)
	println(m.Box{}.w[1].q)
	println(Circle{}.z)
}
