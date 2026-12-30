module holder

import shapes as zone

pub fn show() string {
	c := chan [zone.limit]u8{}
	return '${typeof(c).name}'
}
