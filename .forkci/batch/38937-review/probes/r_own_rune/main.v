pub struct Box {
pub:
	k int
	v rune = 'abc'.runes()[1]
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
