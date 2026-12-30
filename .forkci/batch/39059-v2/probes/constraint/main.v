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

fn (r Receiver) sum[T Shape](list ...T) int {
	mut n := 0
	for x in list {
		n += x.area()
	}
	return n
}

fn main() {
	r := Receiver{}
	println(r.sum(Square{2}, Square{3}))
}
