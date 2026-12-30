@[has_globals]
module store

pub struct Item {
pub mut:
	n int
}

pub __global items = [Item{}]

pub fn grow(mut i Item) {
	i.n++
}

pub fn grow_first() {
	grow(mut items[0])
}
