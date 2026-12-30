module main

fn hidden() int {
	return deeper() + 1
}

fn deeper() int {
	return 6
}

pub struct Box {
pub:
	a int = hidden()
	b []int = [1].map(it + deeper())
}

pub struct Outer {
pub:
	boxes [2]Box
	box Box
}



fn main() {
	o := Outer{}
	println("${o.box.a} ${o.box.b} ${o.boxes[1].a} ${o.boxes[1].b}")
}
