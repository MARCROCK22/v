module lib

pub struct Item {
pub:
	name string
}

fn make(n int) Item {
	return Item{'n${n}'}
}

pub const items = [[1, 2].map(make(it))]
pub const names = [items[0].map(it.name)]
