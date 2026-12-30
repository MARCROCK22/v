pub struct Box {
pub:
	k int
	v [][]int = [[1, 2], [3]].map(it.map(it + 1))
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
