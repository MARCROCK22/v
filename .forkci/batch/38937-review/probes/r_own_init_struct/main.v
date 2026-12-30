pub struct Circle {
pub:
	r int = 7
}

pub struct Box {
pub:
	k int
	v []Circle = []Circle{len: 2, init: Circle{r: index}}
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(b.v.map(it.r))
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
