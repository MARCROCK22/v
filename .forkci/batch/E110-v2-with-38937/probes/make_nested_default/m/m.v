module m

fn first() int {
	return 3
}

pub struct Box {
pub:
	n int = first()
}

pub struct Outer {
pub:
	box Box = Box{}
}
