module user

import draw.zone

pub fn show() string {
	return '${zone.limit} ${sizeof(zone.Row)}'
}
