import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	x := m.Box{}.v[1]
	println(x == none)
	println(Circle{}.z)
}
