pub struct Box {
pub:
	k int
	v int = {
		'a': 1
		'b': 2
	}.len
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
