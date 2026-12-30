module holder

import maps.zone

pub struct Rows {
pub:
	plain [zone.limit]int
}

pub fn cells() [zone.limit]int {
	return Rows{}.plain
}

pub interface Source {
	cells() [zone.limit]int
}

struct Own {}

fn (o Own) cells() [zone.limit]int {
	return cells()
}

pub fn source() Source {
	return Own{}
}
