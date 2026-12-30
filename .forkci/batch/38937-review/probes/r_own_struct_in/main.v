pub struct Circle {
pub:
	r int = 7
}

pub struct Box {
pub:
	k int
	v bool = Circle{} in [Circle{}]
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(b.v)
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
