module geo

type Small = u8

pub const n = u8(200)
pub const sum = n + n
pub const aliased = Small(200) + Small(200)
pub const size = int(sum)

pub struct Box {
pub:
	data [sum]u8
	more [n + n]u8
}

pub fn block() [sum]u8 {
	return [sum]u8{}
}

pub fn aliased_len() int {
	return [aliased]u8{}.len
}
