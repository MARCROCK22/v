module zone

import lib.other as zone

pub const limit = 7

pub struct Box[T] {
pub:
	data [zone.limit]T
}

pub fn made() string {
	b := Box[u8]{}
	return '${b.data.len} ${sizeof(Box[u8])}'
}
