module zone

import lib.zone

__global total = 70

pub const names = ['app', 'two']
pub const all = zone.names.len + names.len
pub const first = zone.names[0]

pub fn bump() int {
	total += zone.bump()
	return total
}
