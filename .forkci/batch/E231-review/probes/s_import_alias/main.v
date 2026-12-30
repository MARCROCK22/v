import shapes
import other as mid

struct Outer {
	thing shapes.Thing
}

fn main() {
	o := Outer{}
	println(shapes.show(o.thing))
	println(mid.Item{
		text: 'x'
	}.text)
}
