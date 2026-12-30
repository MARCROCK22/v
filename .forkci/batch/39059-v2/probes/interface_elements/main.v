struct Receiver {
	n int = 7
}

interface Shape {
	area() int
}

struct Square {
	a int
}

fn (s Square) area() int {
	return s.a * s.a
}

fn (r Receiver) show[T](list ...T) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	println(r.show(Shape(Square{2}), Shape(Square{3})))
}
