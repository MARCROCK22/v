module user

import draw.zone
import holder

pub fn show() string {
	r := holder.rows()
	return '${zone.limit} ${r.plain.len} ${r.sized.len} ${holder.cells().len} ${holder.cells()}'
}
