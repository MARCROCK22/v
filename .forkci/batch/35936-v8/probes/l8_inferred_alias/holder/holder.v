module holder

import gen
import shapes as zone

pub fn show() string {
	cells := [zone.limit]u8{}
	return '${gen.size_of(cells)} ${gen.size_of([zone.limit]u16{})}'
}
