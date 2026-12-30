module holder

import maps.zone

pub struct Rows {
	plain [zone.limit]u8
}

pub fn show() string {
	return '${sizeof(Rows)}'
}
