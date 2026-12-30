module lib

import items

pub const cloned = items.clone()
pub const upper = items.to_upper()

pub struct Config {
pub:
	n int = items.clone()
	s string = items.first() + items.to_upper()
}

pub fn text() string {
	return $tmpl('page.txt')
}
