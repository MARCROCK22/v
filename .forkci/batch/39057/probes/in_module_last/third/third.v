module third

import left

pub struct Item {
pub:
	c int = 8
}

pub type Both = left.Item | Item

pub fn show(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		Item { 'own ${b.c}' }
	}
}

pub fn own() Both {
	return Item{9}
}
