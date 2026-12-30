module user

import draw.zone

type Row = [zone.limit]u8

pub fn text() string {
	row := Row([zone.limit]u8{})
	s := "${row.len} ${sizeof(Row)}"
	return s
}
