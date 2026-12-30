import shapes
import other

struct Outer {
	thing shapes.Thing
}

fn main() {
	o := Outer{}
	println(shapes.show(o.thing))
	println(other.Item{
		text: 'x'
	}.text)
}
