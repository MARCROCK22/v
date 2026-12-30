module config

pub struct Table {
pub mut:
	item Item
}

pub struct Item {
pub mut:
	n int
}

pub const numbers = [Item{}]
pub const table = Table{}

pub fn (mut i Item) raise() {
	i.n++
}
