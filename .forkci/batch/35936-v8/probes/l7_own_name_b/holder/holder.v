module holder

import draw.zone

pub fn rows() zone.Rows {
	return zone.Rows{}
}

pub fn cells() [zone.limit]int {
	return zone.cells()
}
