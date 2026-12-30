module holder

import draw.zone

pub fn cells() [zone.wide]int {
	return [1, 2, 3, 4, 5, 6]!
}

pub fn total(cells [zone.wide]int) int {
	return cells[5] + cells.len
}
