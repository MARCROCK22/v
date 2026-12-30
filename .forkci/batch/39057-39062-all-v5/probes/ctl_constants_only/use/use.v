module use

import lib.zone

pub fn text() string {
	row := [zone.limit]u8{}
	return "${row.len} ${zone.number()}"
}
