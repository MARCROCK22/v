pub struct Box {
pub:
	k int
	v IError = error('x')
}

struct Mine {
	box Box
}

fn show(b Box) {
	println(b.v.msg())
}

fn main() {
	show(Box{})
	show(Mine{}.box)
	show(Box{ k: 1 })
}
