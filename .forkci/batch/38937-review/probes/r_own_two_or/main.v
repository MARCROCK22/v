const nums = [4, 5]

fn find(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const size = 3

pub struct Box {
pub:
	k int
	v int = nums[9] or { find(0) or { size } }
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
