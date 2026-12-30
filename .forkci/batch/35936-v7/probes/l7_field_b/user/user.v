module user

import maps.zone
import holder

pub fn show() string {
	r := holder.Rows{}
	return '${r.plain.len} ${r.named.len} ${r.deep.len} ${r.deep[0].len} ${r.shared.len}'
}
