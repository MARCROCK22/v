module user

import draw.zone
import holder

pub fn show() string {
	return '${holder.cells().len} ${holder.cells()}'
}
