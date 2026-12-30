module user

import draw.zone
import holder

pub fn show() string {
	cells := holder.cells()
	mut n := 0
	for cell in cells {
		n += cell + 1
	}
	return '${zone.limit} ${cells.len} ${n} ${cells}'
}
