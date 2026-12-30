module holder

import maps.zone

type Cell = [zone.limit]u8 | int

pub fn show() string {
	cell := Cell([zone.limit]u8{})
	cells := cell as [zone.limit]u8
	return '${cell is [zone.limit]u8} ${cells.len}'
}
