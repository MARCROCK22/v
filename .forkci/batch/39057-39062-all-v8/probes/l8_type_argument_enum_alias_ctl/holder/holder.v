module holder

import gen
import shapes as zone

pub fn show() string {
	return '${gen.size[[int(zone.Size.big)]u8]()}'
}
