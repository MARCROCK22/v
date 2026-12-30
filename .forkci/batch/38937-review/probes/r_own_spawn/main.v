fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v thread int = spawn twice(2)
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(b.v.wait())
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
