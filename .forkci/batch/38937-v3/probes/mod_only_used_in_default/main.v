import m



fn main() {
	o := m.Outer{}
	println("${o.box.a} ${o.box.b} ${o.boxes[1].a} ${o.boxes[1].b}")
}
