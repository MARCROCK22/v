const size = 3

pub struct Box {
pub:
	k int
	v int = match size {
		1...3 { 1 }
		else { 2 }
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
