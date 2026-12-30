import items
import shapes

type Shape = int | string

fn main() {
	println(Shape{} is int)
	s := items.Item{}.shape
	if s is shapes.Circle {
		println(s.v)
	}
	o := *items.Other{}.shape
	if o is shapes.Circle {
		println(o.v)
	}
}
