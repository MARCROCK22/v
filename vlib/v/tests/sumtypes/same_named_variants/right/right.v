module right

import left

pub struct Item {
pub:
	name string = 'right'
	b    int    = 2
}

pub enum Kind {
	low  = 7
	high = 9
}

// Mixed names the type of this module last, and without the module.
pub type Mixed = left.Item | Item

pub fn mixed_text(m Mixed) string {
	return match m {
		left.Item { 'left ${m.a}' }
		Item { '${m.name} ${m.b}' }
	}
}

pub fn own_mixed(b int) Mixed {
	return Item{
		b: b
	}
}
