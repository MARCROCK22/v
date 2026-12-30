module holder

import maps.zone

pub fn show() string {
	a := [sizeof(zone.Row)]u8{}
	return '${sizeof(a)}'
}
