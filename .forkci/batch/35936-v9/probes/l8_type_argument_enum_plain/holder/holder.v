module holder

import gen
import maps.zone

pub fn show() string {
	return '${gen.size[[int(zone.Size.big)]u8]()}'
}
