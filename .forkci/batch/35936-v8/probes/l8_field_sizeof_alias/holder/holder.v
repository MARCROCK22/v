module holder

import shapes as zone

struct Rows {
	plain [sizeof(zone.Row)]u8
}

pub fn show() string {
	return '${sizeof(Rows)}'
}
