module zone

import lib.zone

pub const limit = 77

pub fn total() int {
	return zone.number()
}

pub struct Buffer {
	data [limit]u8
}

pub fn field() int {
	return Buffer{}.data.len
}

pub fn size() int {
	arr := [limit]int{}
	return arr.len
}
