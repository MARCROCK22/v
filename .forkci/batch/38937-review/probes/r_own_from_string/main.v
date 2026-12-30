pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v Kind = Kind.from_string('b') or { Kind.a }
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(int(b.v))
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
