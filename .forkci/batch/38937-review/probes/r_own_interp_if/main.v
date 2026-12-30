const size = 3

pub struct Box {
pub:
	k int
	v string = '${if size > 2 { 'a' } else { 'b' }}'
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
