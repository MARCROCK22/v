module calc

pub const box = Box{
	n: 30
}

pub struct Box {
pub:
	n   int
	inc fn (int) int = add_thousand
}

pub fn (b Box) grow(n int) int {
	return b.n + n
}

pub fn Box.start(n int) int {
	return n + 7
}

fn add_thousand(n int) int {
	return n + 1000
}
