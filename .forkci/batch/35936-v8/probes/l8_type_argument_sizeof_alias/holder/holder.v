module holder

import gen
import shapes as zone

pub fn show() string {
	return '${gen.size[[sizeof(zone.Row)]u8]()}'
}
