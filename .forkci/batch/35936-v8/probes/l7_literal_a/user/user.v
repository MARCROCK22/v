module user

import draw.zone
import holder

pub fn show() string {
	a := [zone.limit]int{}
	b := [int(zone.Size.big)]u8{}
	return '${a.len} ${b.len} ${sizeof([zone.limit]u16)} ${holder.own()}'
}
