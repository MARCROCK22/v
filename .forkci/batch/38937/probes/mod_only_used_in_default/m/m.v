module m

fn hidden() int {
	return deeper() + 1
}

fn deeper() int {
	return 6
}

pub struct Box {
pub:
	a int = hidden()
	b []int = [1].map(it + deeper())
}

pub struct Outer {
pub:
	boxes [2]Box
	box Box
}
