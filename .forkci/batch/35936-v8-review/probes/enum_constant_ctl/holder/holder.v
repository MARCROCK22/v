module holder

import maps.zone

pub fn show() string {
	cells := [zone.limit]u8{}
	return '${cells.len}'
}
