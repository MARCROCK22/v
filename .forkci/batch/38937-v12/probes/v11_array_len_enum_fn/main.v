import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	println(int(m.Box{}.v[1]))
	println(Circle{}.z)
}
