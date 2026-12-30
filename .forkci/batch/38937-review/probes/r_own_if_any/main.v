const nums = [4, 5]

pub struct Box {
pub:
	k int
	v int = if nums.any(it > 4) { 1 } else { 2 }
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
