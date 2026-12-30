module unknowns

pub struct Item {
pub:
	n int
}

pub fn find(n int) ?Item {
	return Item{n}
}
