module holder

import maps.zone

pub fn own() string {
	a := [zone.limit]int{}
	b := [int(zone.Size.big)]u8{}
	return '${a.len} ${b.len} ${sizeof([zone.limit]u16)}'
}
