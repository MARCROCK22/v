module geo

pub struct Item {
pub:
	n int = 7
}

pub const item = Item{}
pub const text = ''

pub fn same(x Item) bool {
	return x == Item{}
}
