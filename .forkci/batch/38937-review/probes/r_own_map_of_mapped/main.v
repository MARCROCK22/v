const size = 3

pub struct Box {
pub:
	k int
	v map[string][]int = {
		'a': [1, 2].map(it + size)
	}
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
