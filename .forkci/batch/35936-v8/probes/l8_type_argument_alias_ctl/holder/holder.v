module holder

import gen
import shapes as zone

pub fn show() string {
	return '${gen.size[[zone.limit]u8]()} ${gen.size[[2 * zone.limit]u16]()} ${gen.name[[zone.limit]u8]()}'
}
