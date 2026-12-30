pub struct Holder {
pub:
	list []int
	n    int
}

const size = 3

pub struct Box {
pub:
	k int
	v &Holder = &Holder{
		list: [1].map(it + size)
		n:    size
	}
}

struct Mine {
	box Box
}

fn show(b Box) {
	println('${b.v.list} ${b.v.n}')
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
