module unknowns

pub struct Item {
pub:
	n int
}

pub fn each(items []Item, f fn (Item) ?Item) []Item {
	mut out := []Item{}
	for item in items {
		out << f(item) or { continue }
	}
	return out
}
