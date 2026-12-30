module m

pub struct Item {
pub:
	name string
	size int
}

pub fn (i Item) text() string {
	return '${i.name}${i.size}'
}

pub fn make(n int) Item {
	return Item{'m', n}
}

pub enum Color {
	red
	blue
}

pub type Name = string

pub fn (n Name) loud() string {
	return n.to_upper()
}

const factor = 10

pub const items = [make(1), make(2)]
pub const rows = [[1, 2].map(Item{'r', it * factor})]
pub const names = [items.map(Name(it.text()))]
