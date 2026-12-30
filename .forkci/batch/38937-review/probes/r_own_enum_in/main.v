pub enum Kind {
	a
	b = 5
}

const one = Kind.b

pub struct Box {
pub:
	k int
	v bool = one in [.a, .b]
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
