fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v []int = []int{len: 3, init: twice(index)}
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
