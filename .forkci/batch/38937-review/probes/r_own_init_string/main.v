pub struct Box {
pub:
	k int
	v []string = []string{len: 2, init: '${index}!'}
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
