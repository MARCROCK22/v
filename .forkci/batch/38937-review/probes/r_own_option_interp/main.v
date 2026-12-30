fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

pub struct Box {
pub:
	k int
	v string = '${find(1)}'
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
