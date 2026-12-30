import shapes

fn zero[T]() T {
	return T{}
}

fn main() {
	s := zero[shapes.Item]().shape
	if s is shapes.Circle {
		println(s.v)
	}
}
