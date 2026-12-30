import shapes

struct Outer {
	thing shapes.Maybe[int]
}

fn main() {
	outer := Outer{}
	println(outer.thing is shapes.Item)
}
