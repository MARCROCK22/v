module unknowns

pub struct Item {
pub:
	n int
}

pub fn find(n int) ?Item {
	if n < 0 {
		return none
	}
	return Item{n}
}

pub fn read(n int) !Item {
	if n < 0 {
		return error('negative')
	}
	return Item{n}
}
