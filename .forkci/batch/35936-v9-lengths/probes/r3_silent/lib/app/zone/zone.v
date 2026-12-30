module zone

import lib.zone

pub const limit = 7

pub enum Level {
	low  = 3
	high = 9
}

pub struct Shared {
pub mut:
	n int = 70
}

pub fn Shared.make() Shared {
	return Shared{71}
}

pub fn total() int {
	return 72
}

pub fn text() string {
	return '${zone.limit} ${int(zone.Level.high)} ${zone.Shared{}.n} ${zone.Shared.make().n} ${zone.total()}'
}
