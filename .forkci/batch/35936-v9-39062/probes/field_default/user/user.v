module user

import draw.zone

pub struct Conf {
pub:
	size int = zone.limit * 2
	row  [zone.limit]u8
}

pub fn text() string {
	c := Conf{}
	return "${c.size} ${c.row.len}"
}
