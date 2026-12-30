module re

pub struct Cache {
pub:
	name string = 'pub cache'
}

pub fn (c Cache) hi() string {
	return 'hi ' + c.name
}

pub const limit = 5
pub const text = 'selected'
pub const cache = Cache{}
pub const items = [1, 2, 3]
