const size = 3

const nums = [4, 5]

pub struct Box {
pub:
	k int
	v bool = [1, 2].map(it + size) == nums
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
