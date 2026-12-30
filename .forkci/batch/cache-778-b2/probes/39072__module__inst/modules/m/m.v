module m

pub struct Item {
pub:
	size int
}

pub type Items = []Item
pub type Table = map[string]int

pub fn (i Items) total() int {
	return i.first().size + i.last().size
}
