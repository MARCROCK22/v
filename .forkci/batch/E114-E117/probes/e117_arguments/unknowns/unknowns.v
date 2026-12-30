module unknowns

pub struct Item {
pub mut:
	n int
}

pub fn sum(items []Item) int {
	mut n := 0
	for item in items {
		n += item.n
	}
	return n
}

pub fn count(items ...Item) int {
	return items.len
}

pub fn grow(mut item Item) {
	item.n++
}

pub fn or_zero(item ?Item) int {
	x := item or { return 0 }
	return x.n
}
