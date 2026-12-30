const name = 'abc'

pub struct Box {
pub:
	k int
	v u8 = name[9] or { `z` }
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
