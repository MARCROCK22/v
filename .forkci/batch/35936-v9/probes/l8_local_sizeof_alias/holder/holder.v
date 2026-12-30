module holder

import shapes as zone

pub fn show() string {
	a := [sizeof(zone.Row)]u8{}
	return '${sizeof(a)}'
}
