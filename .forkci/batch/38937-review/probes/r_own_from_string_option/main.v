pub enum Kind {
	a
	b = 5
}

pub struct Box {
pub:
	k int
	v ?Kind = Kind.from_string('b')
}

struct Mine {
	box Box
}

fn show(b Box) {
	if kind := b.v {
		println(int(kind))
	} else {
		println('none')
	}
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
