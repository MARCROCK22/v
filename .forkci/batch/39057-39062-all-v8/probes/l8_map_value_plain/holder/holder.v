module holder

import maps.zone

pub fn show() string {
	m := map[string][zone.limit]u8{}
	return '${m.len} ${typeof(m).name}'
}
