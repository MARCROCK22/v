module shapes

pub struct Box {
pub:
	n int
}

pub fn (b Box) names[U](u U) string {
	return 'box ${b.n} ${u}'
}

pub const sample = Box{7}

pub fn names[U](u U) string {
	return 'module ${u}'
}
