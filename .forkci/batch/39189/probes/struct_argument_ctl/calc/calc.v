module calc

pub fn size(b Box) int {
	return size_of(b)
}

pub struct Box {
pub:
	n    int
	name string
}

fn size_of(b Box) int {
	return b.n + b.name.len
}
