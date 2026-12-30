module calc

pub struct Item {
pub:
	n    int
	name string
}

const inc = add_item

fn add_item(i Item, by int) Item {
	return Item{
		...i
		n: i.n + by
	}
}

pub fn get() Item {
	return inc(Item{ n: 1, name: 'x' }, 1000)
}
