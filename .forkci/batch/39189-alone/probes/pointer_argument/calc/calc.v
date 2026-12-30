module calc

pub const size = size_of

pub struct Box {
pub:
	n int
}

fn size_of(b &Box) int {
	return b.n * 2
}
