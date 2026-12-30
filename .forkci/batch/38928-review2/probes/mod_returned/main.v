import shapes

interface Named {
	n     int
	shape shapes.Shape
}

fn plain() shapes.Item {
	return shapes.Item{}
}

fn res() !shapes.Item {
	return shapes.Item{}
}

fn opt() ?shapes.Item {
	return shapes.Item{}
}

fn zero[T]() T {
	return T{}
}

fn zeroed[T]() T {
	return $zero(T)
}

fn main() {
	println(plain().shape.name())
	println(res() or { panic(err) }.shape.name())
	println(opt() or { panic("none") }.shape.name())
	println(zero[shapes.Item]().shape.name())
	println(zeroed[shapes.Item]().shape.name())
	d := Named(shapes.Item{})
	println(d.shape is shapes.Circle)
}
