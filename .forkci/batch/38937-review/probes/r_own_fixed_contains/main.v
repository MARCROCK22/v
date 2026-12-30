pub struct Box {
pub:
	k int
	v bool = [1, 2]!.contains(2)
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
