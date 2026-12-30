module zone

import lib.other as low

pub const limit = 7

pub struct Box[T] {
pub:
	data [low.limit]T
}

pub fn made() string {
	b := Box[u8]{}
	return '${b.data.len} ${sizeof(Box[u8])}'
}
