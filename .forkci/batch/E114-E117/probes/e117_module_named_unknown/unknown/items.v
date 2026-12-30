module unknown

pub struct Item {
pub:
	n int
}

pub fn find(n int) ?Item {
	return Item{n}
}

pub fn twice(n int) int {
	item := find(n) or { return -1 }
	return item.n * 2
}
