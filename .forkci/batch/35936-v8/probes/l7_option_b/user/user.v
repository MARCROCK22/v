module user

import maps.zone
import holder

pub fn show() string {
	a := holder.maybe() or { return 'none' }
	b := holder.result() or { return 'error' }
	return '${a.len} ${b.len}'
}
