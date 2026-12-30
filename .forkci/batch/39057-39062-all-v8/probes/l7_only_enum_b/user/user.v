module user

import maps.zone
import holder

pub fn show() string {
	return '${holder.cells().len} ${holder.cells()}'
}
