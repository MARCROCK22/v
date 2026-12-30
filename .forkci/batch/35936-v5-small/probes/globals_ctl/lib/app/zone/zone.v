module zone

import lib.zone as outer

__global total = 70

pub const names = ['app', 'two']
pub const all = outer.names.len + names.len
pub const first = outer.names[0]

pub fn bump() int {
	total += outer.bump()
	return total
}
