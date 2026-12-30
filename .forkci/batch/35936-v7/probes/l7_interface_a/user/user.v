module user

import draw.zone
import holder

pub fn show() string {
	s := holder.source()
	return '${s.cells().len} ${s.cells()}'
}
