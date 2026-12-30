import m

struct Circle {
	z int = 1
	w int = 2
}

fn main() {
	println(m.Box{}.v.list[1].q)
	println(Circle{}.z)
}
