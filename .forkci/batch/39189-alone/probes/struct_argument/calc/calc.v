module calc

pub const size = size_of

pub struct Box {
pub:
	n    int
	name string
}

fn size_of(b Box) int {
	return b.n + b.name.len
}
