module user

import draw.zone

fn size(cells [zone.limit]int) int {
	return cells.len
}

pub fn text() string {
	s := size([zone.limit]int{}).str()
	return s
}
